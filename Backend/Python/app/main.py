# main.py — FastAPI application entry point
# Registers all routers and starts the server
# Run with: uvicorn app.main:app --reload

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api.detect import router as detect_router
from app.api.search import router as search_router

app = FastAPI(
    title="Fashion Search API",
    description="API 1: Detect fashion accessories in an image. API 2: Search catalog by visual similarity.",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:4200"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# API 1: POST /detect — accepts image, returns list of detected accessories
app.include_router(detect_router, prefix="/detect", tags=["Detection"])

# API 2: POST /search — accepts image + selected item, returns catalog matches
app.include_router(search_router, prefix="/search", tags=["Catalog Search"])


@app.get("/health")
def health():
    # Health check endpoint — used by load balancers / k8s probes
    return {"status": "ok"}
