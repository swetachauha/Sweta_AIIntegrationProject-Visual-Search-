# finetune_clip.py — Fine-tune CLIP on your own fashion catalog images
#
# ════════════════════════════════════════════════════════════════════════════════
# WHAT IS FINE-TUNING?
# ════════════════════════════════════════════════════════════════════════════════
# CLIP was trained by OpenAI on 400 million general internet image-text pairs.
# It already understands fashion, but it doesn't know YOUR specific catalog's
# visual style (your lighting, your product photography angles, your brand aesthetic).
#
# Fine-tuning = taking the pre-trained CLIP model and continuing to train it
# for a few more steps using YOUR OWN product images + text descriptions.
#
# Result: The fine-tuned model produces embeddings that are better calibrated
# to your specific catalog → more accurate similarity search in API 2.
#
# ════════════════════════════════════════════════════════════════════════════════
# WHEN SHOULD YOU RUN THIS?
# ════════════════════════════════════════════════════════════════════════════════
# Run this script ONCE (or periodically when catalog grows) when:
#   ✓ You have 500+ product images per category (more = better)
#   ✓ Vector search results feel "off" (returns wrong categories)
#   ✓ You want the model tuned to your specific visual style
#
# DO NOT run this:
#   ✗ On every server startup (too slow — takes hours)
#   ✗ Without a GPU (CPU training will take days)
#
# ════════════════════════════════════════════════════════════════════════════════
# WHAT DOES THIS SCRIPT DO?
# ════════════════════════════════════════════════════════════════════════════════
# 1. Loads the base CLIP model (openai/clip-vit-base-patch32) — free from HuggingFace
# 2. Loads your catalog images + text descriptions (from a CSV or folder structure)
# 3. Trains CLIP to better align your product images with their text descriptions
# 4. Saves the fine-tuned model to ./models/clip-fashion-finetuned/
# 5. You then update embedding_service.py to load this saved model instead of base CLIP
#
# ════════════════════════════════════════════════════════════════════════════════
# HOW TO RUN
# ════════════════════════════════════════════════════════════════════════════════
# Prerequisites:
#   - GPU strongly recommended (Google Colab free tier works: colab.research.google.com)
#   - Your catalog images in ./data/catalog_images/ organized by LEAF category name.
#     The folder names must match the DB leaf category names from changeset 007:
#
#       data/catalog_images/
#         women/          ← photos of female models (for gender detection)
#         men/            ← photos of male models
#         kids/           ← photos of children
#         tshirt/         ← t-shirt product photos
#         shirt/          ← collared shirt / blouse product photos
#         pant/           ← trouser / jeans / leggings product photos
#         pumps/          ← heels / court shoes product photos
#         sneakers/       ← sneakers / athletic shoes product photos
#         watch/          ← wrist watch product photos
#         belt/           ← belt product photos
#         hat/            ← hat / cap product photos
#
#     Aim for 100–500+ images per folder. More images = better accuracy.
#     Balanced folders (similar counts per category) produce the best results.
#
#   - OR a CSV file at ./data/catalog.csv with columns: image_path, description, category
#     where `category` is one of the leaf names above.
#
# Run:
#   python scripts/finetune_clip.py
#   python scripts/finetune_clip.py --epochs 5 --batch-size 32 --data-dir ./data/catalog_images
#
# After running, two things use the saved model:
#   1. Detection (API 1 /detect):
#      app/api/detect.py already imports from vision_service_finetuned.py which loads
#      ./models/clip-fashion-finetuned/ automatically.
#   2. Embeddings (API 2 /search):
#      Update embedding_service.py line:
#        _model = CLIPModel.from_pretrained("./models/clip-fashion-finetuned")
#      Then re-run: python scripts/index_catalog.py  (re-embeds all products)

import os
import argparse
import torch
import torch.nn.functional as F
from torch.utils.data import Dataset, DataLoader
from transformers import CLIPModel, CLIPProcessor
from PIL import Image
import csv
from pathlib import Path


# ─── Configuration ─────────────────────────────────────────────────────────────

# Base model to fine-tune — free from HuggingFace
BASE_MODEL_NAME = "openai/clip-vit-base-patch32"

# Where to save the fine-tuned model after training
OUTPUT_MODEL_DIR = "./models/clip-fashion-finetuned"

# Where your training data lives
# Expected folder structure:  DATA_DIR/category_name/image_file.jpg
#   e.g.  data/catalog_images/watch/rolex_sub_001.jpg
#         data/catalog_images/shoes/nike_air_001.jpg
DEFAULT_DATA_DIR = "./data/catalog_images"

# Training hyperparameters
# Epochs: how many full passes through your dataset
# 3-5 epochs is usually enough for fine-tuning (more can overfit)
DEFAULT_EPOCHS = 3

# Batch size: how many image-text pairs to process at once
# Larger = faster training but needs more GPU memory
# 32 works on most GPUs; reduce to 16 if you run out of memory
DEFAULT_BATCH_SIZE = 32

# Learning rate: how fast to update model weights
# Small value (1e-6 to 1e-5) prevents catastrophic forgetting of base CLIP knowledge
LEARNING_RATE = 1e-5


# ─── Dataset Class ─────────────────────────────────────────────────────────────

class FashionCatalogDataset(Dataset):
    """
    PyTorch Dataset that loads your catalog product images and their text descriptions.

    Each item returned is a (image_path, text_description) pair.
    CLIPProcessor later converts these to tensors for model input.

    Supports two data formats:
    1. Folder structure: data/catalog_images/category/image.jpg
       → text description auto-generated as "a photo of a {category}"
    2. CSV file: columns [image_path, description, category]
       → uses the actual product description text (more informative for training)
    """

    def __init__(self, data_dir: str, csv_path: str = None):
        """
        Args:
            data_dir:  Root folder of catalog images (used if no CSV provided)
            csv_path:  Optional path to catalog.csv with columns: image_path, description, category
        """
        self.samples = []  # List of (image_path, text_description) tuples

        if csv_path and Path(csv_path).exists():
            # ── Load from CSV ─────────────────────────────────────────────────
            # CSV gives richer text descriptions → better fine-tuning signal
            # Column format: image_path, description, category
            # e.g.: "data/images/watch001.jpg","Rolex Submariner steel bracelet","watch"
            print(f"Loading training data from CSV: {csv_path}")
            with open(csv_path, newline='', encoding='utf-8') as f:
                reader = csv.DictReader(f)
                for row in reader:
                    image_path = row['image_path']
                    # Use full product description if available, else fall back to category
                    description = row.get('description') or f"a photo of a {row['category']}"
                    if Path(image_path).exists():
                        self.samples.append((image_path, description))
                    else:
                        print(f"  WARNING: Image not found, skipping: {image_path}")

        else:
            # ── Load from folder structure ────────────────────────────────────
            # Walks data_dir and creates a sample for each image file found
            # Category name is derived from the parent folder name
            print(f"Loading training data from folder: {data_dir}")
            supported_extensions = {'.jpg', '.jpeg', '.png', '.webp'}

            # Traverse recursively so nested folders like women/women_belt map to men/women/kids subcategories.
            _PROMPT_MAP = {
                "women":         "a fashion photo of a woman or female model wearing clothes",
                "men":           "a fashion photo of a man or male model wearing clothes",
                "kids":          "a fashion photo of a child wearing clothes",
                "tshirt":        "a product photo of a t-shirt, graphic tee, or casual crew-neck top",
                "shirt":         "a product photo of a collared shirt, button-down shirt, blouse, or dress shirt",
                "pant":          "a product photo of trousers, pants, jeans, leggings, or shorts",
                "heels":         "a product photo of high heels, stilettos, court shoes, or pumps",
                "sneakers":      "a product photo of sneakers, trainers, athletic shoes, or casual shoes",
                "watch":         "a product photo of a wrist watch or smartwatch on a strap",
                "belt":          "a product photo of a leather or fabric fashion waist belt",
                "hat":           "a product photo of a hat, cap, beanie, or headwear",
                "women_belt":    "a product photo of a women belt accessory",
                "women_hat":     "a product photo of a women hat or cap",
                "women_heels":   "a product photo of women pumps, heels, or court shoes",
                "women_footwear": "a product photo of women footwear",
                "women_shirt":   "a product photo of a women shirt or blouse",
                "women_tshirt":  "a product photo of a women t-shirt",
                "women_pant":    "a product photo of a women pant or trousers",
                "men_sneakers":  "a product photo of men sneakers or athletic shoes",
                "men_watch":     "a product photo of a men watch or wrist accessory",
                "men_belt":      "a product photo of a men belt",
                "men_hat":       "a product photo of a men hat or cap",
                "men_shirt":     "a product photo of a men shirt",
                "men_tshirt":    "a product photo of a men t-shirt",
                "men_pant":      "a product photo of a men pant or trousers",
                "kids_accessories":"a product photo of kids accessories",
                "kids_clothing": "a product photo of kids clothing",
                "kids_footwear": "a product photo of kids footwear",
            }

            image_count = 0
            for image_file in Path(data_dir).rglob("*"):
                if not image_file.is_file() or image_file.suffix.lower() not in supported_extensions:
                    continue

                rel = image_file.relative_to(data_dir)
                parts = rel.parts

                # Derive category from folder path.
                # If under root (like data/catalog_images/women/image.jpg): category=women
                # If under subfolder (data/catalog_images/women/women_belt/image.jpg): category=women_belt
                # If file placed directly under data/catalog_images, fallback to clothing.
                if len(parts) == 1:
                    category_name = "clothing"
                elif parts[0] in {"men", "women", "kids"}:
                    if len(parts) == 2:
                        # image directly in gender folder
                        category_name = parts[0]
                    else:
                        # nested subcategory under gender folder
                        subcat = parts[1]
                        if subcat.startswith(parts[0] + "_"):
                            category_name = subcat
                        else:
                            category_name = subcat
                else:
                    # e.g. data/catalog_images/shoes/*.jpg or data/catalog_images/somecat/*
                    category_name = parts[0]

                text_prompt = _PROMPT_MAP.get(
                    category_name,
                    f"a product photo of a {category_name}"
                )

                self.samples.append((str(image_file), text_prompt))
                image_count += 1

                if image_count % 1000 == 0:
                    print(f"  {image_count} images scanned (current category: {category_name})")

                # Print per-category counts only after scan has run; we can accumulate if needed
            print(f"  Loaded {image_count} images from {data_dir}")

        print(f"Total training samples: {len(self.samples)}")

    def __len__(self):
        # Required by PyTorch DataLoader — returns total number of samples
        return len(self.samples)

    def __getitem__(self, idx):
        # Required by PyTorch DataLoader — returns one (image, text) sample
        image_path, text = self.samples[idx]
        # Load image as PIL — CLIPProcessor handles resizing/normalization later
        image = Image.open(image_path).convert("RGB")
        return image, text


# ─── Collate Function ──────────────────────────────────────────────────────────

def collate_fn(batch, processor, device):
    """
    DataLoader calls this to combine individual samples into a batch.

    Takes a list of (image, text) pairs and runs them through CLIPProcessor
    to get properly formatted tensor inputs for the CLIP model.

    Args:
        batch:     List of (PIL_Image, text_string) tuples
        processor: CLIPProcessor instance
        device:    "cuda" or "cpu"

    Returns:
        Dict of tensors ready to pass to CLIPModel
    """
    images, texts = zip(*batch)  # Unzip list of tuples into two separate lists

    # CLIPProcessor:
    #   - Resizes all images to 224x224 and normalizes pixel values
    #   - Tokenizes all text strings into integer token sequences
    #   - Pads/truncates to uniform length
    inputs = processor(
        text=list(texts),
        images=list(images),
        return_tensors="pt",
        padding=True,
        truncation=True,
        max_length=77  # CLIP's maximum text sequence length
    )

    # Move all tensors to GPU (if available)
    return {k: v.to(device) for k, v in inputs.items()}


class CollateFn:
    """Picklable wrapper around collate_fn so it works with num_workers > 0 on Windows."""

    def __init__(self, processor, device):
        self.processor = processor
        self.device = device

    def __call__(self, batch):
        return collate_fn(batch, self.processor, self.device)


# ─── Contrastive Loss ──────────────────────────────────────────────────────────

def clip_contrastive_loss(image_embeddings, text_embeddings, temperature=0.07):
    """
    CLIP's training objective — Contrastive Loss (also called InfoNCE loss).

    WHAT THIS DOES:
    Given a batch of N image-text pairs, the model produces:
      - N image embeddings (vectors)
      - N text embeddings (vectors)

    The goal: for each image, its paired text should have the HIGHEST similarity
    score compared to all other texts in the batch (and vice versa).

    This is like a matching game:
      Image[0] (Rolex watch photo) should match most strongly with Text[0] ("a photo of a watch")
      Image[1] (Nike shoe photo)   should match most strongly with Text[1] ("a photo of shoes")
      etc.

    The loss is high when the model gets these matchings wrong,
    and low when image[i] correctly matches text[i].

    Args:
        image_embeddings: [batch_size, embedding_dim] tensor of L2-normalized image vectors
        text_embeddings:  [batch_size, embedding_dim] tensor of L2-normalized text vectors
        temperature:      Scaling factor — lower = sharper distinctions between matches

    Returns:
        Scalar loss value — minimize this during training
    """

    # Compute cosine similarity between all image-text pairs
    # logits[i][j] = similarity between image[i] and text[j]
    # Shape: [batch_size, batch_size]
    logits = torch.matmul(image_embeddings, text_embeddings.T) / temperature

    # Ground truth: the correct match for image[i] is text[i] (diagonal of the matrix)
    # labels = [0, 1, 2, 3, ..., batch_size-1]
    labels = torch.arange(len(image_embeddings), device=image_embeddings.device)

    # Compute cross-entropy loss in both directions:
    #   image→text: for each image, which text does it best match?
    #   text→image: for each text, which image does it best match?
    # Average both directions for symmetric loss
    loss_img_to_txt = F.cross_entropy(logits, labels)
    loss_txt_to_img = F.cross_entropy(logits.T, labels)

    return (loss_img_to_txt + loss_txt_to_img) / 2.0


# ─── Main Training Loop ────────────────────────────────────────────────────────

def train(data_dir: str, csv_path: str, epochs: int, batch_size: int):
    """
    Main fine-tuning loop.

    Loads base CLIP, trains it on catalog images, saves the fine-tuned model.
    Run time: ~1-3 hours on a GPU with 5000 images; ~days on CPU (not recommended).

    Args:
        data_dir:   Path to folder of catalog images organized by category
        csv_path:   Optional path to catalog.csv (overrides folder structure if provided)
        epochs:     Number of training epochs (full passes through dataset)
        batch_size: Images per training step
    """

    # ── Device setup ───────────────────────────────────────────────────────────
    device = "cuda" if torch.cuda.is_available() else "cpu"
    print(f"Training device: {device}")
    if device == "cpu":
        print("  WARNING: CPU training is very slow. Consider Google Colab (free GPU).")

    # ── Load base CLIP model and processor ────────────────────────────────────
    # This downloads ~600MB on first run; cached locally after that
    print(f"\nLoading base model: {BASE_MODEL_NAME}")
    processor = CLIPProcessor.from_pretrained(BASE_MODEL_NAME)
    model = CLIPModel.from_pretrained(BASE_MODEL_NAME).to(device)

    # ── Fine-tuning strategy: freeze early layers, train later layers ─────────
    # CLIP has two encoders: vision_model (processes images) and text_model (processes text)
    # Each encoder has many transformer layers.
    #
    # We freeze the early layers (they learned basic features like edges, colors)
    # and only train the later layers (they learned high-level semantic features like "watch style")
    # This prevents catastrophic forgetting and speeds up training.
    #
    # Freeze all parameters first
    for param in model.parameters():
        param.requires_grad = False

    # Unfreeze only the last 2 transformer blocks of the vision encoder
    # These layers handle high-level visual understanding — most relevant for our task
    for block in model.vision_model.encoder.layers[-2:]:
        for param in block.parameters():
            param.requires_grad = True

    # Unfreeze the final projection layer (maps encoder output to embedding space)
    # This is critical — it's what controls how image embeddings are positioned in vector space
    for param in model.visual_projection.parameters():
        param.requires_grad = True

    # Count how many parameters we're actually training
    trainable = sum(p.numel() for p in model.parameters() if p.requires_grad)
    total     = sum(p.numel() for p in model.parameters())
    print(f"Trainable parameters: {trainable:,} / {total:,} ({100*trainable/total:.1f}%)")

    # ── Dataset and DataLoader ─────────────────────────────────────────────────
    dataset = FashionCatalogDataset(data_dir=data_dir, csv_path=csv_path)
    if len(dataset) == 0:
        raise ValueError(f"No training images found in {data_dir}. Check folder structure.")

    # DataLoader batches samples and shuffles order each epoch
    # num_workers=2: loads next batch in background while GPU trains current batch
    dataloader = DataLoader(
        dataset,
        batch_size=batch_size,
        shuffle=True,          # Shuffle so model doesn't memorize order
        num_workers=2,
        collate_fn=CollateFn(processor, device)
    )

    # ── Optimizer ─────────────────────────────────────────────────────────────
    # AdamW: Adam optimizer with weight decay — standard for transformer fine-tuning
    # Only pass trainable parameters (frozen params have requires_grad=False)
    optimizer = torch.optim.AdamW(
        [p for p in model.parameters() if p.requires_grad],
        lr=LEARNING_RATE,
        weight_decay=0.01  # L2 regularization — prevents overfitting
    )

    # ── Training loop ──────────────────────────────────────────────────────────
    print(f"\nStarting fine-tuning: {epochs} epochs, batch size {batch_size}")
    model.train()  # Enable dropout and batch norm training behavior

    for epoch in range(epochs):
        total_loss = 0.0
        num_batches = 0

        for batch_idx, inputs in enumerate(dataloader):
            # ── Forward pass ───────────────────────────────────────────────
            # Feed image + text tensors through CLIP
            outputs = model(**inputs)

            # Extract normalized embeddings
            # CLIP normalizes embeddings to unit sphere — required for cosine similarity
            image_embeds = outputs.image_embeds / outputs.image_embeds.norm(dim=-1, keepdim=True)
            text_embeds  = outputs.text_embeds  / outputs.text_embeds.norm(dim=-1, keepdim=True)

            # ── Compute contrastive loss ───────────────────────────────────
            loss = clip_contrastive_loss(image_embeds, text_embeds)

            # ── Backward pass (gradient computation) ──────────────────────
            optimizer.zero_grad()   # Clear gradients from previous step
            loss.backward()         # Compute gradients via backpropagation
            optimizer.step()        # Update model weights

            total_loss += loss.item()
            num_batches += 1

            # Print progress every 10 batches
            if (batch_idx + 1) % 10 == 0:
                avg_loss = total_loss / num_batches
                print(f"  Epoch {epoch+1}/{epochs} | Batch {batch_idx+1}/{len(dataloader)} | Loss: {avg_loss:.4f}")

        epoch_loss = total_loss / num_batches
        print(f"Epoch {epoch+1} complete. Average loss: {epoch_loss:.4f}")

    # ── Save the fine-tuned model ──────────────────────────────────────────────
    # Saves model weights + config to OUTPUT_MODEL_DIR
    # You can later load it with: CLIPModel.from_pretrained(OUTPUT_MODEL_DIR)
    print(f"\nSaving fine-tuned model to: {OUTPUT_MODEL_DIR}")
    os.makedirs(OUTPUT_MODEL_DIR, exist_ok=True)
    model.save_pretrained(OUTPUT_MODEL_DIR)
    processor.save_pretrained(OUTPUT_MODEL_DIR)
    print("Fine-tuning complete!")
    print(f"\nNext step: Update embedding_service.py to load from '{OUTPUT_MODEL_DIR}'")
    print("Then re-run: python scripts/index_catalog.py (to re-embed all products)")


# ─── Entry Point ──────────────────────────────────────────────────────────────

if __name__ == "__main__":
    # Allow configuration via command-line arguments
    parser = argparse.ArgumentParser(
        description="Fine-tune CLIP on your fashion catalog images"
    )
    parser.add_argument(
        "--data-dir", type=str, default=DEFAULT_DATA_DIR,
        help=f"Path to catalog images folder (default: {DEFAULT_DATA_DIR})"
    )
    parser.add_argument(
        "--csv", type=str, default=None,
        help="Optional: path to catalog.csv with columns [image_path, description, category]"
    )
    parser.add_argument(
        "--epochs", type=int, default=DEFAULT_EPOCHS,
        help=f"Number of training epochs (default: {DEFAULT_EPOCHS})"
    )
    parser.add_argument(
        "--batch-size", type=int, default=DEFAULT_BATCH_SIZE,
        help=f"Batch size (default: {DEFAULT_BATCH_SIZE}, reduce to 16 if out of GPU memory)"
    )

    args = parser.parse_args()

    train(
        data_dir=args.data_dir,
        csv_path=args.csv,
        epochs=args.epochs,
        batch_size=args.batch_size
    )
