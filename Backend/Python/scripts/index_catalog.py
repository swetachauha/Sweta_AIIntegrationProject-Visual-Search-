# index_catalog.py — Pre-embed all catalog products into ChromaDB
#
# ════════════════════════════════════════════════════════════════════════════════
# WHAT IS THIS SCRIPT?
# ════════════════════════════════════════════════════════════════════════════════
# Before API 2 (/search) can find similar products, every product in your catalog
# must be converted to an embedding (vector) and stored in ChromaDB.
#
# This script does exactly that — it's a one-time setup step (and re-run whenever
# you add new products to your catalog).
#
# Think of it like building a search index:
#   - Google indexes websites before you search them
#   - This script indexes your catalog images before users search them
#
# ════════════════════════════════════════════════════════════════════════════════
# FLOW
# ════════════════════════════════════════════════════════════════════════════════
# 1. Connect to MySQL (Java service) to get all product records
# 2. For each product, download its image (from image_url)
# 3. Generate CLIP embedding for that image
# 4. Store the embedding in ChromaDB with product metadata (category, product_code)
# 5. ChromaDB is now ready for vector search in vector_search_service.py
#
# ════════════════════════════════════════════════════════════════════════════════
# WHEN TO RE-RUN
# ════════════════════════════════════════════════════════════════════════════════
#   ✓ First time setup (before any user can search)
#   ✓ After adding new products to MySQL catalog
#   ✓ After running finetune_clip.py (new model = new embeddings = re-index everything)
#   ✗ Do NOT run during API server uptime (ChromaDB writes can interfere with reads)
#
# ════════════════════════════════════════════════════════════════════════════════
# HOW TO RUN
# ════════════════════════════════════════════════════════════════════════════════
#   python scripts/index_catalog.py
#   python scripts/index_catalog.py --model ./models/clip-fashion-finetuned  (after fine-tuning)
#   python scripts/index_catalog.py --batch-size 64 --reset  (reset and reindex from scratch)

import argparse
import requests
import io
import torch
from PIL import Image
from transformers import CLIPModel, CLIPProcessor
import chromadb
from chromadb.config import Settings as ChromaSettings
from pathlib import Path

# Default paths — can be overridden via CLI args
DEFAULT_MODEL      = "openai/clip-vit-base-patch32"  # Use fine-tuned path after finetune_clip.py
DEFAULT_CHROMA_DIR = "./chroma_store"
DEFAULT_COLLECTION = "fashion_catalog"
DEFAULT_BATCH_SIZE = 64

# Java catalog service URL — fetches all products from MySQL
# Reads from env var so Docker (http://java:8080) and local dev (http://localhost:8080) both work
import os
JAVA_SERVICE_URL = os.environ.get("JAVA_CATALOG_SERVICE_URL", "http://localhost:8080") + "/api/catalog"


def load_clip_model(model_path: str):
    """
    Loads CLIP model and processor from a path or HuggingFace model name.

    Args:
        model_path: HuggingFace model ID (e.g. "openai/clip-vit-base-patch32")
                    OR local path to fine-tuned model (e.g. "./models/clip-fashion-finetuned")

    Returns:
        Tuple of (CLIPModel, CLIPProcessor, device_string)
    """
    print(f"Loading CLIP model: {model_path}")
    processor = CLIPProcessor.from_pretrained(model_path)
    model     = CLIPModel.from_pretrained(model_path)

    device = "cuda" if torch.cuda.is_available() else "cpu"
    model  = model.to(device).eval()  # eval() = inference mode, no gradients

    print(f"  Model loaded on: {device}")
    return model, processor, device


def fetch_all_products(java_service_url: str) -> list[dict]:
    """
    Fetches all products from the Java catalog service (which reads from MySQL).

    The Java service exposes GET /api/catalog/all for indexing purposes.
    Returns list of dicts: [{productId, name, category, imageUrl, ...}, ...]
    """
    print(f"Fetching product catalog from Java service: {java_service_url}/all")
    response = requests.get(f"{java_service_url}/all", timeout=30)
    response.raise_for_status()
    #products = response.json().get("products", [])
    products = response.json()
    print(f"  Found {len(products)} products to index")
    return products


def image_to_embedding(image: Image.Image, model, processor, device) -> list[float]:
    """
    Converts a PIL image to a CLIP embedding vector.

    Args:
        image:     PIL Image object
        model:     Loaded CLIPModel
        processor: Loaded CLIPProcessor
        device:    "cuda" or "cpu"

    Returns:
        List of floats (512 dimensions) — the image's visual fingerprint
    """
    inputs = processor(images=image, return_tensors="pt").to(device)

    with torch.no_grad():
        # Extract image features (embeddings) from CLIP's vision encoder
        features = model.get_image_features(**inputs)

    # Handle different return types from get_image_features
    if hasattr(features, 'pooler_output'):
        # Some models return BaseModelOutputWithPooling
        features = features.pooler_output
    elif hasattr(features, 'last_hidden_state'):
        # Fallback to last hidden state if pooler_output not available
        features = features.last_hidden_state.mean(dim=1)  # Mean pool if needed

    # Normalize to unit vector — required for cosine similarity in ChromaDB
    features = features / features.norm(dim=-1, keepdim=True)
    return features.squeeze().tolist()


def normalize_category(category: str) -> str:
    """
    Strips the gender/audience prefix from a leaf category name so that
    ChromaDB metadata matches the selected_item sent by the UI.

    Examples:
        "women_pumps"    → "pumps"
        "men_shirt"      → "shirt"
        "kids_clothing"  → "clothing"
        "accessories"    → "accessories"  (unchanged — already a root)
    """
    for prefix in ("men_", "women_", "kids_"):
        if category.startswith(prefix):
            return category[len(prefix):]
    return category


def download_image(image_url: str) -> Image.Image | None:
    """
    Downloads a product image from a URL and returns it as a PIL Image.
    Returns None if download fails (so we can skip and continue).

    Args:
        image_url: HTTP(S) URL to the product image

    Returns:
        PIL Image in RGB mode, or None if download failed
    """
    try:
        response = requests.get(image_url, timeout=10)
        response.raise_for_status()
        image = Image.open(io.BytesIO(response.content)).convert("RGB")
        return image
    except Exception as e:
        print(f"  WARNING: Failed to download image {image_url}: {e}")
        return None


def index_catalog(model_path: str, chroma_dir: str, collection_name: str,
                  batch_size: int, reset: bool):
    """
    Main indexing function — embeds all catalog products and stores in ChromaDB.

    Args:
        model_path:      Path to CLIP model (HuggingFace ID or local fine-tuned path)
        chroma_dir:      Local directory where ChromaDB stores its data
        collection_name: ChromaDB collection name (must match vector_search_service.py config)
        batch_size:      How many products to process before saving to ChromaDB
        reset:           If True, wipes the existing ChromaDB collection first (full reindex)
    """

    # ── Load CLIP model ────────────────────────────────────────────────────────
    model, processor, device = load_clip_model(model_path)

    # ── Connect to ChromaDB ────────────────────────────────────────────────────
    # chroma_client = chromadb.Client(ChromaSettings(
    #     chroma_db_impl="duckdb+parquet",
    #     persist_directory=chroma_dir,
    #     anonymized_telemetry=False
    # ))
    chroma_client = chromadb.PersistentClient(
    path=chroma_dir
    )

    if reset:
        # Wipe existing collection — useful after fine-tuning (old embeddings are stale)
        print(f"Resetting ChromaDB collection: {collection_name}")
        try:
            chroma_client.delete_collection(collection_name)
        except Exception:
            pass  # Collection may not exist yet — that's fine

    # Get or create the collection
    # hnsw:space=cosine — ChromaDB uses cosine distance for similarity (best for CLIP embeddings)
    collection = chroma_client.get_or_create_collection(
        name=collection_name,
        metadata={"hnsw:space": "cosine"}
    )
#     collection = chroma_client.get_or_create_collection(
#     name=collection_name,
#     # No HNSW required; pure Python vector store
#     metadata={}
# )
    print(f"ChromaDB collection '{collection_name}' ready at: {chroma_dir}")

    # ── Fetch all products from Java/MySQL ─────────────────────────────────────
    products = fetch_all_products(JAVA_SERVICE_URL)

    # ── Embed and index each product ──────────────────────────────────────────
    # Process in batches for memory efficiency
    batch_ids, batch_embeddings, batch_metadatas = [], [], []
    indexed_count = 0
    skipped_count = 0

    print(f"\nIndexing {len(products)} products (batch size: {batch_size})...")

    for i, product in enumerate(products):
        product_id = product.get("productId")
        image_url  = product.get("imageUrl")
        category   = product.get("category") or "unknown"

        if not image_url:
            print(f"  SKIP {product_id}: no image URL")
            skipped_count += 1
            continue

        # Convert relative URLs (e.g. /images/products/foo.jpg) to absolute
        if image_url.startswith("/"):
            base_url = JAVA_SERVICE_URL.split("/api/")[0]  # "http://localhost:8080"
            image_url = base_url + image_url

        # Download the product image
        image = download_image(image_url)
        if image is None:
            skipped_count += 1
            continue

        # Generate CLIP embedding for this product image
        embedding = image_to_embedding(image, model, processor, device)

        # Collect for batch insert into ChromaDB
        batch_ids.append(product_id)          # Document ID = product_code (matches MySQL)
        batch_embeddings.append(embedding)
        batch_metadatas.append({
            "category": category,             # Used for WHERE filter in vector_search_service.py
            "name": product.get("name", ""),
            "brand": product.get("brand", ""),
            "price": str(product.get("price", "")),
            "model_path": model_path          # Track which model was used for this embedding
        })

        # When batch is full, upsert into ChromaDB and clear batch
        if len(batch_ids) >= batch_size:
            collection.upsert(
                ids=batch_ids,
                embeddings=batch_embeddings,
                metadatas=batch_metadatas
            )
            indexed_count += len(batch_ids)
            print(f"  Indexed {indexed_count}/{len(products)} products...")
            batch_ids, batch_embeddings, batch_metadatas = [], [], []

    # Insert any remaining products in the last partial batch
    if batch_ids:
        collection.upsert(
            ids=batch_ids,
            embeddings=batch_embeddings,
            metadatas=batch_metadatas
        )
        indexed_count += len(batch_ids)

    # Persist ChromaDB to disk (survives server restarts)
    #chroma_client.persist()

    print(f"\nIndexing complete!")
    print(f"  Indexed:  {indexed_count} products")
    print(f"  Skipped:  {skipped_count} products (missing image URL or download failed)")
    print(f"  Location: {chroma_dir}")
    print(f"\nVector search (API 2) is now ready to use.")


# ─── Entry Point ──────────────────────────────────────────────────────────────

if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Index all catalog product images into ChromaDB for vector search"
    )
    parser.add_argument(
        "--model", type=str, default=DEFAULT_MODEL,
        help=f"CLIP model path or HuggingFace ID (default: {DEFAULT_MODEL}). "
             "Use ./models/clip-fashion-finetuned after running finetune_clip.py"
    )
    parser.add_argument(
        "--chroma-dir", type=str, default=DEFAULT_CHROMA_DIR,
        help=f"ChromaDB storage directory (default: {DEFAULT_CHROMA_DIR})"
    )
    parser.add_argument(
        "--collection", type=str, default=DEFAULT_COLLECTION,
        help=f"ChromaDB collection name (default: {DEFAULT_COLLECTION})"
    )
    parser.add_argument(
        "--batch-size", type=int, default=DEFAULT_BATCH_SIZE,
        help=f"Products per ChromaDB batch insert (default: {DEFAULT_BATCH_SIZE})"
    )
    parser.add_argument(
        "--reset", action="store_true",
        help="Wipe existing ChromaDB collection before indexing (full reindex)"
    )

    args = parser.parse_args()

    index_catalog(
        model_path=args.model,
        chroma_dir=args.chroma_dir,
        collection_name=args.collection,
        batch_size=args.batch_size,
        reset=args.reset
    )
