# alternatives/ — Drop-in replacements for services that use paid external APIs
#
# Each file in this folder is a free, self-hosted alternative to its counterpart
# in the parent services/ folder.
#
# How to swap:
#   In app/api/detect.py, change the import line:
#
#   FROM (paid - Claude API):
#     from app.services.vision_service import detect_accessories
#
#   TO (free - fashion-clip, runs locally):
#     from app.services.alternatives.vision_service_fashionclip import detect_accessories
#
# The function signatures are identical — no other code changes needed.
#
# Files:
#   vision_service_fashionclip.py  → Replaces vision_service.py
#                                    Uses HuggingFace fashion-clip instead of Claude Vision
#                                    Completely free, no API key, runs on your machine
