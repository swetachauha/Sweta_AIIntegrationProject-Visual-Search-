# schemas.py — Pydantic models for request/response validation
# FastAPI uses these to auto-validate incoming payloads and auto-generate OpenAPI docs

from pydantic import BaseModel
from typing import List, Optional


# ─── API 1: /detect ──────────────────────────────────────────────────────────

class DetectRequest(BaseModel):
    # Base64-encoded image string sent from the UI
    image_base64: str

    # Optional MIME type hint (e.g. "image/jpeg", "image/png")
    mime_type: Optional[str] = "image/jpeg"


class DetectResponse(BaseModel):
    # Detected gender/audience category: "men", "women", "kids", or None if not determinable
    gender: Optional[str] = None

    # Detected leaf-node clothing items (e.g. ["shirt", "pant", "tshirt"])
    clothing: List[str] = []

    # Detected leaf-node footwear items (e.g. ["pumps", "sneakers"])
    footwear: List[str] = []

    # Detected leaf-node accessories items (e.g. ["watch", "belt", "hat"])
    accessories: List[str] = []


# ─── API 2: /search ───────────────────────────────────────────────────────────

class SearchRequest(BaseModel):
    # The same image the user originally uploaded (used to extract visual embedding)
    image_base64: str

    # The specific item the user selected from the detect response
    # e.g. "watch"
    selected_item: str

    # Optional filters forwarded to the Java catalog service
    max_results: Optional[int] = 20
    min_price: Optional[float] = None
    max_price: Optional[float] = None
    brand: Optional[str] = None


class ProductMatch(BaseModel):
    # Catalog product ID — used to fetch full details from Java/MySQL
    product_id: str

    # Product name from catalog
    name: str

    # Visual similarity score (0.0 to 1.0) — higher is more similar
    similarity_score: float

    # Product image URL from catalog
    image_url: Optional[str] = None

    # Price in catalog
    price: Optional[float] = None

    # Brand name
    brand: Optional[str] = None

    # Whether the item is in stock
    in_stock: Optional[bool] = None


class SearchResponse(BaseModel):
    # The item that was searched
    searched_item: str

    # Ordered list of matches — most similar first
    matches: List[ProductMatch]
