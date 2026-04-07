# embedding_service.py — Generates visual embeddings using CLIP
#
# What is an embedding?
#   A vector (list of floats) that numerically represents the visual content of an image.
#   Images that look similar will have vectors that are "close" in space.
#   This is what powers "find visually similar products" — not exact pixel matching.
#
# Why CLIP?
#   CLIP (by OpenAI) was trained on image-text pairs and understands fashion items well.
#   It's free, runs locally, and produces high-quality 512-dim vectors.

import base64
import io
from PIL import Image
from transformers import CLIPProcessor, CLIPModel
import torch
from app.config import settings

# Load CLIP model once at startup — expensive to reload per request
# Prefer the fine-tuned local model if available, fall back to the base model
import os as _os
_FINETUNED_MODEL_PATH = "./models/clip-fashion-finetuned"
_model_name = _FINETUNED_MODEL_PATH if _os.path.isdir(_FINETUNED_MODEL_PATH) else settings.clip_model_name
_model = CLIPModel.from_pretrained(_model_name)
_processor = CLIPProcessor.from_pretrained(_model_name)


async def generate_image_embedding(image_base64: str) -> list[float]:
    """
    Converts a base64 image into a CLIP embedding vector.

    Args:
        image_base64: Base64-encoded image string

    Returns:
        A list of floats (512 dimensions) representing the image visually.
        This vector is used to search the ChromaDB vector store.
    """

    # Decode base64 string back to raw image bytes
    image_bytes = base64.b64decode(image_base64)
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    # Preprocess image for CLIP (resize, normalize, convert to tensor)
    inputs = _processor(images=image, return_tensors="pt")

    # Generate embedding — no gradient needed (inference only)
    with torch.no_grad():
        output = _model.get_image_features(**inputs)

    # get_image_features may return a tensor or a ModelOutput object depending on
    # the transformers version — extract the tensor if needed
    if hasattr(output, "pooler_output"):
        image_features = output.pooler_output
    elif hasattr(output, "last_hidden_state"):
        image_features = output.last_hidden_state[:, 0, :]
    else:
        image_features = output  # already a plain tensor

    # Normalize the vector to unit length (important for cosine similarity search)
    image_features = image_features / image_features.norm(dim=-1, keepdim=True)

    # Convert tensor to plain Python list for storage/transfer
    return image_features.squeeze().tolist()
