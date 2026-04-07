# vector_search_service.py — Searches ChromaDB for visually similar catalog products
#
# What is ChromaDB?
#   An open-source vector database that stores product embeddings.
#   Given a query embedding, it returns the N most similar stored embeddings.
#   "Similar" = small cosine distance between the vectors.
#
# Pre-requisite (one-time setup):
#   All catalog product images must be pre-embedded using embedding_service.py
#   and loaded into ChromaDB. See scripts/index_catalog.py for that process.

import chromadb
from chromadb.config import Settings as ChromaSettings
from app.config import settings


def _normalize_category(category: str) -> str:
    """Strip gender prefix so 'women_pumps' → 'pumps', matching ChromaDB metadata."""
    for prefix in ("men_", "women_", "kids_"):
        if category.startswith(prefix):
            return category[len(prefix):]
    return category

# # Initialize ChromaDB client (persistent — survives restarts)
# _chroma_client = chromadb.Client(ChromaSettings(
#     chroma_db_impl="duckdb+parquet",
#     persist_directory=settings.chroma_persist_directory,
#     anonymized_telemetry=False
# ))

# Initialize ChromaDB persistent client
_chroma_client = chromadb.PersistentClient(
    path=settings.chroma_persist_directory
)

# Get (or create) the collection that holds all product embeddings
_collection = _chroma_client.get_or_create_collection(
    name=settings.chroma_collection_name,
    metadata={"hnsw:space": "cosine"}  # Use cosine similarity (best for CLIP embeddings)
)


async def find_similar_products(
    embedding: list[float],
    category: str,
    max_results: int = 20
) -> list[dict]:
    """
    Queries ChromaDB for the most visually similar products to the given embedding.
    Filters by category (e.g. "watch") so results are relevant to user's selection.

    Args:
        embedding:   CLIP vector of the user's uploaded image
        category:    User-selected item type (e.g. "watch", "shoes")
        max_results: Max number of similar products to return

    Returns:
        List of dicts with product_id and similarity_score
        e.g. [{"product_id": "P001", "similarity_score": 0.97}, ...]
    """

    # Count how many docs match this category to avoid ChromaDB ValueError:
    # "Number of requested results N is greater than number of elements matching the filter"
    matching_count = len(_collection.get(where={"category": category})["ids"])
    if matching_count == 0:
        return []
    safe_n = min(max_results, matching_count)

    # Query ChromaDB — filter by full category (e.g. "women_shirt") so only women's shirts match
    results = _collection.query(
        query_embeddings=[embedding],
        n_results=safe_n,
        where={"category": category},  # Metadata filter — category stored at index time
        include=["metadatas", "distances"]         # Get metadata and similarity distances back
    )

    raw_matches = []
    for product_id, distance, metadata in zip(
        results["ids"][0],
        results["distances"][0],
        results["metadatas"][0]
    ):
        raw_matches.append({
            "product_id": product_id,
            # Convert cosine distance to similarity score (distance 0 = identical = score 1.0)
            "similarity_score": round(1 - distance, 4),
            "category": metadata.get("category")
        })

    return raw_matches
