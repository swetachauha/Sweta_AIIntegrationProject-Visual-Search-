# search.py — API 2: POST /search
# Accepts an image + the user-selected accessory name
# Returns ranked catalog products visually similar to that accessory
#
# Flow:
#   1. Generate CLIP embedding from the uploaded image (focused on selected item)
#   2. Query ChromaDB vector store for top-N nearest product embeddings
#   3. Call Java catalog service to enrich results with price, stock, brand etc.
#   4. Return ranked, enriched product list to UI

from fastapi import APIRouter, HTTPException
from app.models.schemas import SearchRequest, SearchResponse
from app.services.embedding_service import generate_image_embedding
from app.services.vector_search_service import find_similar_products
from app.services.catalog_client import enrich_with_catalog_details

router = APIRouter()


@router.post("/", response_model=SearchResponse)
async def search_catalog_endpoint(request: SearchRequest):
    """
    API 2 — Visual Catalog Search

    Accepts a base64 image and the item the user selected (e.g. "watch").
    Generates a visual embedding of the image using CLIP.
    Searches ChromaDB for the most visually similar products in that category.
    Calls the Java Spring Boot service to fetch full product metadata from MySQL.
    Returns sorted matches (exact + nearby similar) back to UI.
    """
    try:
        # Step 1: Convert the image to a CLIP embedding vector (float array)
        embedding = await generate_image_embedding(request.image_base64)

        # Step 2: Search vector DB for top matches filtered by selected category
        raw_matches = await find_similar_products(
            embedding=embedding,
            category=request.selected_item,
            max_results=request.max_results
        )

        # Step 3: Enrich raw vector results with product details from Java/MySQL
        enriched_matches = await enrich_with_catalog_details(
            raw_matches=raw_matches,
            filters={
                "min_price": request.min_price,
                "max_price": request.max_price,
                "brand": request.brand
            }
        )

        return SearchResponse(
            searched_item=request.selected_item,
            matches=enriched_matches
        )

    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Search failed: {str(e)}")
