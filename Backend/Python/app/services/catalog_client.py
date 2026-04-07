# catalog_client.py — HTTP client that calls the Java Spring Boot catalog service
#
# Why a separate Java service for catalog data?
#   - Product metadata (price, brand, stock, description) lives in MySQL
#   - Java + JPA + HikariCP handles MySQL connection pooling more efficiently
#   - Java service can apply SQL-level filters (price range, brand, in-stock)
#   - Python stays focused on AI/ML — clean separation of concerns
#
# Communication: Python calls Java over HTTP (REST)
# In production this could use gRPC for lower latency

import httpx
from app.config import settings
from app.models.schemas import ProductMatch


def _clean_filters(filters: dict) -> dict:
    """
    Removes filter values that mean 'no filter':
      - None values
      - Price fields that are 0 or negative (UI default — not a real constraint)
      - Brand that is empty or the Swagger placeholder 'string'
    """
    cleaned = {}
    for k, v in filters.items():
        if v is None:
            continue
        if k in ("min_price", "max_price") and v <= 0:
            continue
        if k == "brand" and (not v or v.strip().lower() == "string"):
            continue
        cleaned[k] = v
    return cleaned


async def enrich_with_catalog_details(
    raw_matches: list[dict],
    filters: dict
) -> list[ProductMatch]:
    """
    Takes the raw vector search results (product IDs + similarity scores)
    and calls the Java catalog service to fetch full product details.

    The Java service queries MySQL via JPA and applies any business filters
    (price range, brand, in-stock) before returning enriched product data.

    Args:
        raw_matches: List of {product_id, similarity_score} from ChromaDB
        filters:     Optional business filters (min_price, max_price, brand)

    Returns:
        List of ProductMatch objects with full metadata, still sorted by similarity
    """

    product_ids = [m["product_id"] for m in raw_matches]

    # Build a map for fast score lookup after Java enriches the data
    score_map = {m["product_id"]: m["similarity_score"] for m in raw_matches}

    # POST to Java catalog service — sends product IDs + filters
    # Java queries MySQL for those IDs and applies filters, returns metadata
    async with httpx.AsyncClient() as client:
        response = await client.post(
            f"{settings.java_catalog_service_url}/api/catalog/enrich",
            json={
                "productIds": product_ids,
                "filters": _clean_filters(filters)
            },
            timeout=10.0  # 10 second timeout — Java service should respond fast
        )
        response.raise_for_status()
        catalog_data = response.json()  # List of product dicts from Java

    # Merge catalog metadata with similarity scores and build response models
    enriched = []
    for product in catalog_data.get("products", []):
        pid = product["productId"]
        enriched.append(ProductMatch(
            product_id=pid,
            name=product.get("name", ""),
            similarity_score=score_map.get(pid, 0.0),
            image_url=product.get("imageUrl"),
            price=product.get("price"),
            brand=product.get("brand"),
            in_stock=product.get("inStock")
        ))

    # Sort by similarity score descending — best matches first
    enriched.sort(key=lambda x: x.similarity_score, reverse=True)
    return enriched
