#!/bin/bash
# start.sh — Python backend startup script
# 1. Fine-tunes CLIP if model missing and enough training images exist
# 2. Starts FastAPI server
# 3. In background: waits for Java, then auto-indexes ChromaDB if empty

JAVA_URL="${JAVA_CATALOG_SERVICE_URL:-http://java-backend:8080}"
CHROMA_DIR="${CHROMA_PERSIST_DIRECTORY:-/app/chroma_store}"
COLLECTION="${CHROMA_COLLECTION_NAME:-fashion_catalog}"
MODEL_DIR="./models/clip-fashion-finetuned"
DATA_DIR="./data/catalog_images"

# ── Step 1: Fine-tune CLIP if model missing and images available ─────────────
if [ ! -d "$MODEL_DIR" ]; then
  IMAGE_COUNT=$(find "$DATA_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.webp" \) 2>/dev/null | wc -l)
  echo "Fine-tuned model not found. Training images found: ${IMAGE_COUNT}"
  if [ "$IMAGE_COUNT" -gt "10" ]; then
    echo "Starting fine-tuning (this may take a while)..."
    python scripts/finetune_clip.py --epochs 5 --batch-size 16 --data-dir "$DATA_DIR"
    echo "Fine-tuning complete. Model saved to $MODEL_DIR"
  else
    echo "Not enough training images (need >10, found ${IMAGE_COUNT}) — skipping fine-tuning."
    echo "Add images to $DATA_DIR and restart to trigger fine-tuning."
  fi
else
  echo "Fine-tuned model found at $MODEL_DIR — skipping fine-tuning."
fi

# ── Step 2: Run indexing in background after server is up ────────────────────
(
  echo "[indexer] Waiting for Java catalog service..."
  TIMEOUT=180
  ELAPSED=0
  until curl -sf "${JAVA_URL}/api/catalog/all" > /dev/null 2>&1; do
    if [ $ELAPSED -ge $TIMEOUT ]; then
      echo "[indexer] WARNING: Java service not ready after ${TIMEOUT}s — skipping auto-index."
      exit 0
    fi
    sleep 5
    ELAPSED=$((ELAPSED + 5))
    echo "[indexer] ... waiting for Java (${ELAPSED}s)"
  done

  echo "[indexer] Java service ready. Checking ChromaDB..."
  COUNT=$(python -c "
import chromadb
try:
    client = chromadb.PersistentClient(path='${CHROMA_DIR}')
    col = client.get_or_create_collection('${COLLECTION}')
    print(col.count())
except:
    print(0)
" 2>/dev/null)

  if [ "$COUNT" -gt "0" ]; then
    echo "[indexer] ChromaDB already has ${COUNT} embeddings — skipping index."
  else
    echo "[indexer] ChromaDB is empty — running catalog indexer..."
    python scripts/index_catalog.py
    echo "[indexer] Indexing complete."
  fi
) &

# ── Step 3: Start FastAPI server in foreground ───────────────────────────────
echo "Starting FastAPI server..."
exec python -m uvicorn app.main:app --host 0.0.0.0 --port 8000
