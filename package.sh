#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  Package the project into a distributable tar.gz
#  Usage:  bash package.sh
#  Output: fashion-ordering-system.tar.gz (in parent directory)
# ─────────────────────────────────────────────────────────────
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_NAME="$(basename "$PROJECT_DIR")"
OUTPUT_FILE="${PROJECT_DIR}/../fashion-ordering-system.tar.gz"

echo "Packaging project: $PROJECT_NAME"
echo "Output: $OUTPUT_FILE"
echo ""

cd "$PROJECT_DIR/.."

tar -czf "$OUTPUT_FILE" \
  --exclude="./${PROJECT_NAME}/.git" \
  --exclude="./${PROJECT_NAME}/.idea" \
  --exclude="./${PROJECT_NAME}/.vscode" \
  --exclude="./${PROJECT_NAME}/node_modules" \
  --exclude="./${PROJECT_NAME}/Backend/Java/target" \
  --exclude="./${PROJECT_NAME}/Backend/Java/.idea" \
  --exclude="./${PROJECT_NAME}/Backend/Python/__pycache__" \
  --exclude="./${PROJECT_NAME}/Backend/Python/app/**/__pycache__" \
  --exclude="./${PROJECT_NAME}/Backend/Python/.venv" \
  --exclude="./${PROJECT_NAME}/Backend/Python/chroma_store" \
  --exclude="./${PROJECT_NAME}/Backend/Python/.env" \
  --exclude="./${PROJECT_NAME}/Frontend/retail/node_modules" \
  --exclude="./${PROJECT_NAME}/Frontend/retail/.angular" \
  --exclude="./${PROJECT_NAME}/Frontend/retail/dist" \
  --exclude="./${PROJECT_NAME}/*.tar.gz" \
  --exclude="./${PROJECT_NAME}/fashion-ordering-system.tar.gz" \
  "./${PROJECT_NAME}"

SIZE=$(du -sh "$OUTPUT_FILE" | cut -f1)
echo "Done! Package created: $OUTPUT_FILE ($SIZE)"
echo ""
echo "To share with teammates:"
echo "  1. Send them the .tar.gz file"
echo "  2. They extract it:  tar -xzf fashion-ordering-system.tar.gz"
echo "  3. They run:         bash ${PROJECT_NAME}/start.sh"
