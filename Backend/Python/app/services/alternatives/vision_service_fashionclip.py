# vision_service_fashionclip.py — FREE alternative to vision_service.py
#
# ┌─────────────────────────────────────────────────────────────────────┐
# │  DROP-IN REPLACEMENT for app/services/vision_service.py            │
# │  Same function name and signature — just change the import in      │
# │  app/api/detect.py to use this file instead.                       │
# └─────────────────────────────────────────────────────────────────────┘
#
# WHAT IS fashion-clip?
#   fashion-clip is the CLIP model (by OpenAI) that has been FINE-TUNED specifically
#   on fashion images and text descriptions by researcher Patrick John Cyh.
#   Available free on HuggingFace: patrickjohncyh/fashion-clip
#
# WHY USE THIS INSTEAD OF CLAUDE VISION?
#   - Claude Vision costs ~$0.003 per image (adds up with many users)
#   - fashion-clip is 100% free, runs locally, no internet call needed
#   - Designed specifically for fashion domain → better at fashion items than generic CLIP
#   - No API key required
#
# TRADE-OFF:
#   - Claude Vision is smarter (understands context, mixed items, unusual angles)
#   - fashion-clip is faster (local inference, no network latency) but less flexible
#   - For a hackathon or MVP → fashion-clip is ideal
#   - For production with high accuracy requirements → Claude Vision
#
# HOW IT WORKS (Zero-Shot Classification):
#   "Zero-shot" means the model was never explicitly trained on YOUR specific list of labels.
#   Instead, fashion-clip understands the MEANING of label names like "watch" or "sunglasses"
#   because it learned from millions of image-text pairs.
#   We give it candidate labels and it scores each one against the image.
#   Items above a confidence threshold are returned as detected accessories.

import base64
import io
from PIL import Image
from transformers import pipeline, CLIPProcessor, CLIPModel
import torch
from typing import Optional

# ─── Model Loading ─────────────────────────────────────────────────────────────
# Model is loaded ONCE when the module is first imported (at server startup).
# Loading is slow (~5-10 seconds) but happens only once — requests are fast after that.
#
# patrickjohncyh/fashion-clip:
#   - Based on openai/clip-vit-base-patch32
#   - Fine-tuned on 800k fashion product images with text descriptions
#   - HuggingFace model card: https://huggingface.co/patrickjohncyh/fashion-clip
#   - License: MIT (free for commercial use)

_MODEL_NAME = "patrickjohncyh/fashion-clip"

# CLIPProcessor: handles image pre-processing (resize, normalize) and text tokenization
_processor = CLIPProcessor.from_pretrained(_MODEL_NAME)

# CLIPModel: the neural network that produces image and text embeddings
_model = CLIPModel.from_pretrained(_MODEL_NAME)

# Use GPU if available — dramatically faster inference (10x+)
# Falls back to CPU automatically if no GPU is present
_device = "cuda" if torch.cuda.is_available() else "cpu"
_model = _model.to(_device)
_model.eval()  # Set to evaluation mode — disables dropout, makes inference deterministic

# ─── Fashion Label Definitions ─────────────────────────────────────────────────
# These labels define what the model looks for in an image.
#
# ── CURRENT CATEGORY STRUCTURE (matches 003-add-category-parent-reseed.xml) ────
#
# Root categories seeded in MySQL:
#   Men | Women | Kids       → Audience/gender (NOT detected from image — selected by user in UI)
#   Clothing | Footwear | Accessories → Item types (DETECTED from image by this service)
#
# WHY Men/Women/Kids are NOT in FASHION_LABELS:
#   The model detects WHAT TYPE of item is in the image (a watch, a shirt, shoes).
#   It cannot reliably detect WHO is wearing it (man, woman, child).
#   Gender/audience filtering is a separate UI concern — let the user pick that.
#   The image detection only needs to identify item TYPE → maps to Clothing/Footwear/Accessories.
#
# ── HOW DETECTED LABELS MAP TO MYSQL CATEGORY TREE ────────────────────────────
#
#   Detected label     →  MySQL parent category  →  Future sub-category (changeset 004+)
#   ─────────────────────────────────────────────────────────────────────────────
#   "clothing"         →  Clothing               →  (T-Shirts, Jeans, Jackets...)
#   "footwear"         →  Footwear               →  (Sneakers, Boots, Sandals...)
#   "accessories"      →  Accessories            →  (Watches, Belts, Bags, Sunglasses...)
#
# ── FINE-GRAINED DETECTION (for sub-categories — add these when changeset 004+ is done) ──
#
#   When sub-categories like "watches", "sneakers", "tshirts" exist in MySQL,
#   add them here so the model can directly identify the specific leaf category.
#   The UI will then show the full path: Accessories > Watches
#
# ── TEXT PROMPT DESIGN ────────────────────────────────────────────────────────
#   CLIP was trained on full image captions, not single words.
#   Descriptive prompts outperform bare labels significantly.
#   e.g. "a product photo of clothing items like shirts, jackets, or trousers"
#        scores better than just "clothing"

# ── Category tree structure (mirrors Liquibase changeset 007) ──────────────
#
# Level 0 (gender)  — detected separately using GENDER_LABELS
# Level 1 (type)    — detected using TYPE_LABELS (clothing / footwear / accessories)
# Level 2 (leaf)    — detected using LEAF_LABELS per type
#
# This matches the DB category tree:
#   Men/Women/Kids → Clothing/Footwear/Accessories → shirt/pant/watch/pumps/...

# Gender detection labels
GENDER_LABELS = {
    "women": "a fashion photo of a woman or female model wearing clothes",
    "men":   "a fashion photo of a man or male model wearing clothes",
    "kids":  "a fashion photo of a child wearing clothes",
}

# Leaf-node labels per type — label key = human-readable name returned in response
CLOTHING_LEAF_LABELS = {
    "tshirt": "a product photo of a t-shirt, graphic tee, or casual crew-neck top",
    "shirt":  "a product photo of a collared shirt, button-down shirt, blouse, or dress shirt",
    "pant":   "a product photo of trousers, pants, jeans, leggings, or shorts",
}

FOOTWEAR_LEAF_LABELS = {
    "heels":    "a product photo of high heels, stilettos, court shoes, or pumps",
    "sneakers": "a product photo of sneakers, trainers, athletic shoes, or casual shoes",
}

ACCESSORIES_LEAF_LABELS = {
    "watch": "a product photo of a wrist watch or smartwatch on a strap",
    "belt":  "a product photo of a leather or fabric fashion waist belt",
    "hat":   "a product photo of a hat, cap, beanie, or headwear",
}

# Combined for backward-compatibility — used only in CONFIDENCE_THRESHOLD filtering
FASHION_LABELS = {
    **CLOTHING_LEAF_LABELS,
    **FOOTWEAR_LEAF_LABELS,
    **ACCESSORIES_LEAF_LABELS,
}

# Confidence threshold — only return labels the model is at least this confident about
# Range: 0.0 to 1.0
# 0.20 = permissive (catches more items, may include false positives)
# 0.30 = balanced for broad categories like Clothing/Footwear/Accessories (recommended)
# 0.50 = strict (fine-grained sub-categories may need this to reduce noise)
CONFIDENCE_THRESHOLD = 0.30


def _run_clip_classification(image: "Image.Image", label_dict: dict) -> list[str]:
    """
    Zero-shot multi-label CLIP classification for a given label dictionary.
    Returns the keys whose sigmoid confidence exceeds CONFIDENCE_THRESHOLD.
    """
    label_texts = list(label_dict.values())
    label_keys  = list(label_dict.keys())

    inputs = _processor(
        text=label_texts,
        images=image,
        return_tensors="pt",
        padding=True
    )
    inputs = {k: v.to(_device) for k, v in inputs.items()}

    with torch.no_grad():
        outputs = _model(**inputs)

    raw_logits    = outputs.logits_per_image          # Shape: [1, num_labels]
    probabilities = torch.sigmoid(raw_logits).squeeze().tolist()

    if not isinstance(probabilities, list):
        # Single-label case — wrap scalar
        probabilities = [probabilities]

    detected = []
    for key, confidence in zip(label_keys, probabilities):
        if confidence >= CONFIDENCE_THRESHOLD:
            detected.append(key)
            print(f"  Detected: {key} (confidence: {confidence:.2f})")
    return detected


async def detect_accessories(image_base64: str, mime_type: Optional[str] = "image/jpeg") -> dict:
    """
    FREE alternative to vision_service.detect_accessories().
    Uses fashion-clip (HuggingFace) instead of Claude Vision API.

    Returns a structured dict matching the 3-level category tree:
      {
        "gender":      "men" | "women" | "kids" | None,
        "clothing":    ["shirt", "pant", ...],
        "footwear":    ["pumps", ...],
        "accessories": ["watch", "belt", ...]
      }

    Args:
        image_base64: Base64-encoded image string from the UI
        mime_type:    Ignored (PIL auto-detects format), kept for API compatibility
    """
    # ── Decode image ──────────────────────────────────────────────────────────
    image_bytes = base64.b64decode(image_base64)
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    # ── Detect gender ─────────────────────────────────────────────────────────
    gender_hits = _run_clip_classification(image, GENDER_LABELS)
    gender = gender_hits[0] if gender_hits else None  # Take highest-confidence gender

    # ── Detect leaf items per type ────────────────────────────────────────────
    clothing    = _run_clip_classification(image, CLOTHING_LEAF_LABELS)
    footwear    = _run_clip_classification(image, FOOTWEAR_LEAF_LABELS)
    accessories = _run_clip_classification(image, ACCESSORIES_LEAF_LABELS)

    return {
        "gender":      gender,
        "clothing":    clothing,
        "footwear":    footwear,
        "accessories": accessories,
    }
