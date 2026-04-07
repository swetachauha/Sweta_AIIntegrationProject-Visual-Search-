# vision_service_finetuned.py — Detection using YOUR fine-tuned CLIP model
#
# ┌─────────────────────────────────────────────────────────────────────────┐
# │  DROP-IN REPLACEMENT for vision_service.py and vision_service_          │
# │  fashionclip.py.  Same function name and signature.                     │
# │  Switch by changing the import in app/api/detect.py.                   │
# └─────────────────────────────────────────────────────────────────────────┘
#
# DIFFERENCE FROM vision_service_fashionclip.py:
#   That file uses the off-the-shelf `patrickjohncyh/fashion-clip` model trained
#   on generic fashion data.
#   THIS file loads the model YOU fine-tuned with scripts/finetune_clip.py on
#   YOUR OWN catalog images — so it understands your specific product photography
#   style, lighting, and visual vocabulary.
#
# HOW TO ACTIVATE:
#   1. Run `python scripts/finetune_clip.py` first (see training steps below).
#      The trained model is saved to ./models/clip-fashion-finetuned/
#   2. In app/api/detect.py, change the import to:
#        from app.services.alternatives.vision_service_finetuned import detect_accessories
#
# EXPECTED MODEL PATH:
#   ./models/clip-fashion-finetuned/   (relative to the Python/ working directory)
#   Created automatically by finetune_clip.py after training.
#
# RETURNS (same structured dict as all other vision services):
#   {
#     "gender":      "men" | "women" | "kids" | None,
#     "clothing":    ["shirt", "pant", "tshirt"],
#     "footwear":    ["pumps", "sneakers"],
#     "accessories": ["watch", "belt", "hat"]
#   }

import base64
import io
from pathlib import Path
from PIL import Image
from transformers import CLIPProcessor, CLIPModel
import torch
from typing import Optional

# ─── Model Path ────────────────────────────────────────────────────────────────
# This path is written by finetune_clip.py after training completes.
# If the path doesn't exist the import will fail with a clear error message.
_FINETUNED_MODEL_DIR = "./models/clip-fashion-finetuned"

if not Path(_FINETUNED_MODEL_DIR).exists():
    raise FileNotFoundError(
        f"Fine-tuned model not found at '{_FINETUNED_MODEL_DIR}'.\n"
        "Train it first by running:\n"
        "  python scripts/finetune_clip.py\n"
        "Then restart the Python server."
    )

# ─── Model Loading ─────────────────────────────────────────────────────────────
# Loaded ONCE at startup — slow the first time but fast for all subsequent requests.
print(f"[finetuned] Loading fine-tuned CLIP model from {_FINETUNED_MODEL_DIR} ...")
_processor = CLIPProcessor.from_pretrained(_FINETUNED_MODEL_DIR)
_model     = CLIPModel.from_pretrained(_FINETUNED_MODEL_DIR)

_device = "cuda" if torch.cuda.is_available() else "cpu"
_model  = _model.to(_device)
_model.eval()
print(f"[finetuned] Model loaded on {_device}.")

# ─── Category Label Definitions ────────────────────────────────────────────────
# These mirror the leaf nodes in the DB category tree (changeset 007).
# The label KEYS are the human-readable names returned in the response.
# The label VALUES are descriptive text prompts — CLIP scores image vs. these prompts.
#
# Training data folders should match these category names exactly:
#   data/catalog_images/
#     women/        ← gender images
#     men/
#     kids/
#     tshirt/       ← clothing leaf images
#     shirt/
#     pant/
#     pumps/        ← footwear leaf images
#     sneakers/
#     watch/        ← accessories leaf images
#     belt/
#     hat/

GENDER_LABELS = {
    "women": "a fashion photo of a woman or female model wearing clothes",
    "men":   "a fashion photo of a man or male model wearing clothes",
    "kids":  "a fashion photo of a child wearing clothes",
}

CLOTHING_LEAF_LABELS = {
    "tshirt": "a fashion photo of a person wearing a t-shirt, graphic tee, or casual crew-neck top",
    "shirt":  "a fashion photo of a person wearing a collared shirt, button-down shirt, blouse, or dress shirt",
    "pant":   "a fashion photo of a person wearing trousers, pants, jeans, leggings, or shorts",
}

FOOTWEAR_LEAF_LABELS = {
    "heels":    "a fashion photo of a person wearing high heels, stilettos, court shoes, or pumps",
    "sneakers": "a fashion photo of a person wearing sneakers, trainers, athletic shoes, or casual shoes",
}

ACCESSORIES_LEAF_LABELS = {
    "watch": "a fashion photo of a person wearing a wrist watch or smartwatch",
    "belt":  "a fashion photo of a person wearing a leather or fabric fashion waist belt",
    "hat":   "a fashion photo of a person wearing a hat, cap, beanie, or headwear",
}

# Confidence threshold — sigmoid score must exceed this to count as detected.
# Fine-tuned models are usually more confident → raise to 0.80-0.85 for strict precision.
# For person-wearing-clothes photos, higher threshold needed to filter product-photo confusion.
CONFIDENCE_THRESHOLD = 0.80


def _top_n_by_score(scores: dict, n: int = 1, min_score: float = CONFIDENCE_THRESHOLD) -> list[str]:
    """Return the top N labels from scores, requiring min_score and dominant confidence."""
    sorted_items = sorted(scores.items(), key=lambda it: it[1], reverse=True)
    result = []
    
    for i, (key, score) in enumerate(sorted_items[:n]):
        if score < min_score:
            break
        
        # For first item (top choice), always include if above threshold
        if i == 0:
            result.append(key)
        else:
            # For subsequent items, require at least 10% lower score than previous
            # to avoid ambiguity (e.g., same item detected as two variants)
            prev_score = sorted_items[i-1][1]
            if score < prev_score * 0.90:  # 10% gap required
                result.append(key)
    
    return result


# ─── Helpers ───────────────────────────────────────────────────────────────────

def _classify(image: Image.Image, label_dict: dict) -> list[str]:
    """
    Zero-shot multi-label classification using the fine-tuned CLIP model.
    Scores each label in label_dict against the image independently (sigmoid, not softmax).
    Returns keys whose sigmoid confidence >= CONFIDENCE_THRESHOLD.
    """
    label_texts = list(label_dict.values())
    label_keys  = list(label_dict.keys())

    inputs = _processor(
        text=label_texts,
        images=image,
        return_tensors="pt",
        padding=True,
        truncation=True,
        max_length=77,
    )
    inputs = {k: v.to(_device) for k, v in inputs.items()}

    with torch.no_grad():
        outputs = _model(**inputs)

    raw_logits    = outputs.logits_per_image          # Shape: [1, num_labels]
    probabilities = torch.sigmoid(raw_logits).squeeze().tolist()

    if not isinstance(probabilities, list):
        probabilities = [probabilities]  # Single-label edge case

    detected = []
    confidences = {}
    for key, score in zip(label_keys, probabilities):
        confidences[key] = float(score)
        if score >= CONFIDENCE_THRESHOLD:
            detected.append(key)
            print(f"  [finetuned] {key}: {score:.3f}")

    return detected, confidences


# ─── Public API ────────────────────────────────────────────────────────────────

async def detect_accessories(image_base64: str, mime_type: Optional[str] = "image/jpeg") -> dict:
    """
    Detects gender and fashion items from a base64-encoded image using the
    fine-tuned CLIP model saved at ./models/clip-fashion-finetuned/.

    Args:
        image_base64: Base64-encoded image string from the UI.
        mime_type:    Ignored (PIL auto-detects), kept for API compatibility.

    Returns:
        {
          "gender":      "men" | "women" | "kids" | None,
          "clothing":    list[str],   e.g. ["shirt", "pant"]
          "footwear":    list[str],   e.g. ["pumps"]
          "accessories": list[str],   e.g. ["watch"]
        }
    """
    # Decode and open image
    image_bytes = base64.b64decode(image_base64)
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    # Detect gender — choose highest-confidence label (or None)
    _, gender_scores = _classify(image, GENDER_LABELS)
    if not gender_scores:
        gender = None
    else:
        gender = max(gender_scores, key=gender_scores.get)

    # Detect leaf items per type (top N) with debug confidences
    _, clothing_scores       = _classify(image, CLOTHING_LEAF_LABELS)
    _, footwear_scores       = _classify(image, FOOTWEAR_LEAF_LABELS)
    _, accessories_scores    = _classify(image, ACCESSORIES_LEAF_LABELS)

    clothing = _top_n_by_score(clothing_scores, n=2)
    footwear = _top_n_by_score(footwear_scores, n=1)
    accessories = _top_n_by_score(accessories_scores, n=2)

    # Rule-based filtering for known false positive patterns
    # Since model was trained on product images (isolated items), 
    # it can confuse person-wearing photos. Apply domain-specific logic:
    
    # If both shirt and tshirt detected, keep only shirt (more likely on person)
    if "shirt" in clothing and "tshirt" in clothing:
        clothing = ["shirt"]
    
    # When base CLIP saturates (all scores ~1.0), thresholds alone cannot filter false positives.
    # Use relative gap check: only keep a label if it scores > 0.02 above the next highest label.
    # This prevents ties from generating false accessories/footwear.

    def _top_by_gap(scores: dict, gap: float = 0.02) -> list[str]:
        """Return only labels that are clearly dominant (gap above next competitor)."""
        if not scores:
            return []
        sorted_items = sorted(scores.items(), key=lambda x: x[1], reverse=True)
        top_score = sorted_items[0][1]
        # If only one label, include it if above threshold
        if len(sorted_items) == 1:
            return [sorted_items[0][0]] if top_score >= CONFIDENCE_THRESHOLD else []
        second_score = sorted_items[1][1]
        # Only include top label if it clearly beats the second label
        if top_score - second_score >= gap:
            return [sorted_items[0][0]]
        return []

    # Accessories: hat and belt are prone to false positives — apply gap check
    hat_score = accessories_scores.get("hat", 0)
    belt_score = accessories_scores.get("belt", 0)
    watch_score = accessories_scores.get("watch", 0)
    if "hat" in accessories:
        if hat_score < 0.95 or hat_score - max(belt_score, watch_score) < 0.02:
            accessories = [a for a in accessories if a != "hat"]
    if "belt" in accessories:
        if belt_score < 0.93 or belt_score - max(hat_score, watch_score) < 0.02:
            accessories = [a for a in accessories if a != "belt"]

    # Footwear: unreliable on upper-body/product photos — require dominant score
    if footwear:
        footwear = _top_by_gap(footwear_scores, gap=0.02)
        footwear = [f for f in footwear if footwear_scores.get(f, 0) >= 0.97]

    # Prefix detected items with gender to match DB category names
    # Kids use flat parent categories (kids_clothing, kids_footwear, kids_accessories)
    # Men/women use leaf categories (men_shirt, women_sneakers, etc.)
    if gender == "kids":
        clothing    = ["kids_clothing"]    if clothing    else []
        footwear    = ["kids_footwear"]    if footwear    else []
        accessories = ["kids_accessories"] if accessories else []
    elif gender:
        clothing    = [f"{gender}_{item}" for item in clothing]
        footwear    = [f"{gender}_{item}" for item in footwear]
        accessories = [f"{gender}_{item}" for item in accessories]

    return {
        "gender":      gender,
        "clothing":    clothing,
        "footwear":    footwear,
        "accessories": accessories,
    }