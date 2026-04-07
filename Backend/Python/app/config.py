# config.py — Centralized configuration using environment variables
# All secrets (API keys, DB URLs) are read from .env — never hardcoded

from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    # Anthropic API key — only required for Option A (Claude Vision). Not needed for Option C (fine-tuned CLIP).
    anthropic_api_key: str = ""

    # Claude model to use for vision tasks
    claude_model: str = "claude-sonnet-4-6"

    # ChromaDB collection name for storing product embeddings
    chroma_collection_name: str = "fashion_catalog"

    # Path to local ChromaDB storage (or use remote Chroma/Pinecone URL)
    chroma_persist_directory: str = "./chroma_store"

    # Java catalog service base URL — called to fetch full product details by ID
    java_catalog_service_url: str = "http://localhost:8080"

    # CLIP model name from HuggingFace used for generating image embeddings
    clip_model_name: str = "openai/clip-vit-base-patch32"

    class Config:
        env_file = ".env"  # Load from .env file at project root


# Singleton settings instance — import this across the app
settings = Settings()
