# scripts/ — Standalone utility scripts (not part of the running API server)
#
# These are run ONCE manually by a developer or as a scheduled job:
#
#   finetune_clip.py       → Fine-tune the CLIP model on your own catalog images
#                            Run this when you have 500+ images per category
#                            Output: a saved model in /models/ used by embedding_service.py
#
#   index_catalog.py       → Pre-embed all catalog product images into ChromaDB
#                            Run this after adding new products to MySQL
#                            Output: ChromaDB vector store that API 2 searches at runtime
#
# None of these files are imported by the FastAPI app — they are executed directly:
#   python scripts/finetune_clip.py
#   python scripts/index_catalog.py
