# detect.py — API 1: POST /detect
# Accepts an image (base64) and returns a list of fashion accessories detected in it
#
# ── WHICH DETECTION SERVICE TO USE? ─────────────────────────────────────────────
#
# OPTION A (default): Claude Vision — Paid, high accuracy, no GPU needed
#   Uses Anthropic's Claude API. Costs ~$0.003/image. Needs ANTHROPIC_API_KEY in .env
#   Best for: production, high accuracy, diverse/unusual images
#   Import below: from app.services.vision_service import detect_accessories
#
# OPTION B: fashion-clip — FREE, runs locally, no API key needed
#   Uses HuggingFace fashion-clip model. Costs $0. Needs a decent CPU (GPU = faster).
#   Best for: hackathon, MVP, budget-constrained, offline environments
#   To switch: comment out OPTION A import and uncomment OPTION B import below
#
# Both options expose the SAME function signature:
#   detect_accessories(image_base64: str, mime_type: str) -> list[str]
# So swapping is a ONE LINE change here — nothing else in the codebase changes.
# ─────────────────────────────────────────────────────────────────────────────────

from fastapi import APIRouter, HTTPException
from app.models.schemas import DetectRequest, DetectResponse

# OPTION A — Claude Vision (paid, highest accuracy)
#from app.services.vision_service import detect_accessories

# OPTION B — Off-the-shelf fashion-clip (free, no training needed)
#from app.services.alternatives.vision_service_fashionclip import detect_accessories

# OPTION C — Your fine-tuned CLIP model (free, best accuracy for YOUR catalog)
#   Requires running: python scripts/finetune_clip.py  first.
from app.services.alternatives.vision_service_finetuned import detect_accessories

router = APIRouter()


@router.post("/", response_model=DetectResponse)
async def detect_accessories_endpoint(request: DetectRequest):
    """
    API 1 — Detect Fashion Items (full category tree)

    Accepts a base64-encoded image from the UI.
    Returns a structured response identifying:
      - gender   : "men" | "women" | "kids" | null
      - clothing : list of leaf-node clothing items (e.g. ["shirt", "pant"])
      - footwear : list of leaf-node footwear items (e.g. ["pumps"])
      - accessories : list of leaf-node accessory items (e.g. ["watch"])

    Example for a woman wearing a watch, shirt, pants, and pumps:
      {
        "gender": "women",
        "clothing": ["shirt", "pant"],
        "footwear": ["pumps"],
        "accessories": ["watch"]
      }
    """
    try:
        result = await detect_accessories(
            image_base64=request.image_base64,
            mime_type=request.mime_type
        )
        return DetectResponse(
            gender=result.get("gender"),
            clothing=result.get("clothing", []),
            footwear=result.get("footwear", []),
            accessories=result.get("accessories", []),
        )

    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Detection failed: {str(e)}")