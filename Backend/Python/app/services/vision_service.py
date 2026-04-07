# vision_service.py — Calls Claude Vision API to detect fashion items with full category tree
#
# Returns a structured DetectResponse matching the 3-level category hierarchy:
#   Level 0 (gender)  : men | women | kids
#   Level 1 (type)    : clothing | footwear | accessories
#   Level 2 (leaf)    : shirt | pant | tshirt | watch | belt | hat | heels | sneakers ...
#
# The detect API now returns the EXACT LAST NODE (leaf) for each detected item,
# grouped by type, plus the detected gender.

import anthropic
import json
from app.config import settings

_client = anthropic.Anthropic(api_key=settings.anthropic_api_key)


async def detect_accessories(image_base64: str, mime_type: str = "image/jpeg") -> dict:
    """
    Sends the image to Claude Vision with a structured prompt.
    Identifies gender, and for each visible item returns the most-specific
    (leaf-node) category from the 3-level tree.

    Args:
        image_base64: Base64-encoded image bytes
        mime_type: MIME type of the image (e.g. "image/jpeg")

    Returns:
        dict with keys:
          gender      : str or None  — "men" | "women" | "kids"
          clothing    : list[str]    — leaf names e.g. ["shirt", "pant"]
          footwear    : list[str]    — leaf names e.g. ["heels"]
          accessories : list[str]    — leaf names e.g. ["watch"]
    """

    # ── Category tree the prompt is aware of ───────────────────────────────────
    # This mirrors the DB tree seeded by Liquibase changeset 007.
    # When new leaf categories are added to the DB, add them here too.
    #
    # Gender detection:
    #   Look at the person(s) in the image. If no person is visible, return null.
    #
    # Leaf node names returned MUST exactly match these values:
    #   clothing   → tshirt | shirt | pant
    #   footwear   → heels | sneakers
    #   accessories → watch | belt | hat
    #
    # If the item type is visible but no specific leaf fits, omit it from that type's list
    # (don't invent new names).

    prompt = """
    Analyse this fashion image carefully and return a JSON object with EXACTLY these four keys:

    {
      "gender":      <"men" | "women" | "kids" | null>,
      "clothing":    <array of zero or more leaf names from: ["tshirt", "shirt", "pant"]>,
      "footwear":    <array of zero or more leaf names from: ["heels", "sneakers"]>,
      "accessories": <array of zero or more leaf names from: ["watch", "belt", "hat"]>
    }

    Rules:
    1. gender — identify the gender/audience of the person wearing the items:
       - "women" if the model/person appears to be a woman
       - "men"   if the model/person appears to be a man
       - "kids"  if the model/person appears to be a child
       - null    if no person is visible or gender is ambiguous
    2. clothing — list every visible clothing item using ONLY these exact names:
       - "tshirt" → any t-shirt, graphic tee, casual crew-neck top
       - "shirt"  → any collared shirt, button-down shirt, blouse, dress shirt
       - "pant"   → any trousers, pants, jeans, leggings, shorts
    3. footwear — list every visible footwear item using ONLY these exact names:
       - "heels"    → heels, stilettos, court shoes, heels
       - "sneakers" → sneakers, trainers, athletic shoes, loafers, casual shoes
    4. accessories — list every visible accessory using ONLY these exact names:
       - "watch" → any wristwatch or smartwatch
       - "belt"  → any waist belt or fashion belt
       - "hat"   → any hat, cap, beanie, or headwear
    5. Each leaf name must appear at most ONCE per array even if multiple of that type are visible.
    6. Do NOT add keys beyond the four listed. Do NOT add explanations or markdown.
    7. Return ONLY the raw JSON object — no code fences, no extra text.

    Examples:
      Woman wearing watch + shirt + trousers + high heels →
        {"gender":"women","clothing":["shirt","pant"],"footwear":["heels"],"accessories":["watch"]}
      Man wearing t-shirt + sneakers →
        {"gender":"men","clothing":["tshirt"],"footwear":["sneakers"],"accessories":[]}
      Product-only image (no person) with a wristwatch →
        {"gender":null,"clothing":[],"footwear":[],"accessories":["watch"]}
    """

    response = _client.messages.create(
        model=settings.claude_model,
        max_tokens=256,
        messages=[
            {
                "role": "user",
                "content": [
                    {
                        "type": "image",
                        "source": {
                            "type": "base64",
                            "media_type": mime_type,
                            "data": image_base64
                        }
                    },
                    {
                        "type": "text",
                        "text": prompt
                    }
                ]
            }
        ]
    )

    raw_text = response.content[0].text.strip()
    result = json.loads(raw_text)

    # Normalise: ensure all expected keys are present
    return {
        "gender":      result.get("gender"),
        "clothing":    result.get("clothing", []),
        "footwear":    result.get("footwear", []),
        "accessories": result.get("accessories", []),
    }