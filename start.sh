#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  Fashion Ordering System – one-command launcher
#  Usage:  bash start.sh
# ─────────────────────────────────────────────────────────────
set -e

# ── 0. Require Docker ────────────────────────────────────────
if ! command -v docker &>/dev/null; then
  echo "ERROR: Docker is not installed or not in PATH."
  echo "       Install Docker Desktop from https://www.docker.com/products/docker-desktop"
  exit 1
fi

if ! docker info &>/dev/null; then
  echo "ERROR: Docker daemon is not running."
  echo "       Please start Docker Desktop and try again."
  exit 1
fi

# ── 1. Create .env if missing ────────────────────────────────
if [ ! -f .env ]; then
  echo "No .env file found – creating from .env.example ..."
  cp .env.example .env

  echo ""
  echo "┌─────────────────────────────────────────────────────┐"
  echo "│  An Anthropic API key is required for AI features.  │"
  echo "│  Get one free at: https://console.anthropic.com     │"
  echo "└─────────────────────────────────────────────────────┘"
  read -rp "Enter your ANTHROPIC_API_KEY (or press Enter to skip): " api_key
  if [ -n "$api_key" ]; then
    if [[ "$OSTYPE" == "darwin"* ]]; then
      sed -i '' "s|ANTHROPIC_API_KEY=.*|ANTHROPIC_API_KEY=${api_key}|" .env
    else
      sed -i "s|ANTHROPIC_API_KEY=.*|ANTHROPIC_API_KEY=${api_key}|" .env
    fi
    echo "API key saved to .env"
  else
    echo "Skipped – you can add it later in .env"
  fi
  echo ""
fi

# ── 2. Build & start all services ───────────────────────────
echo "Building and starting Fashion Ordering System ..."
docker compose up --build -d

# ── 3. Wait for healthy services (up to 3 min) ───────────────
echo ""
echo "Waiting for all services to become healthy ..."
TIMEOUT=180
ELAPSED=0
INTERVAL=10

while [ $ELAPSED -lt $TIMEOUT ]; do
  UNHEALTHY=$(docker compose ps --format json 2>/dev/null \
    | grep -c '"Health":"starting"\|"Health":"unhealthy"' || true)

  ALL_UP=$(docker compose ps --format json 2>/dev/null \
    | grep -c '"State":"running"' || true)

  if [ "$ALL_UP" -ge 4 ] && [ "$UNHEALTHY" -eq 0 ]; then
    break
  fi

  sleep $INTERVAL
  ELAPSED=$((ELAPSED + INTERVAL))
  echo "  ... still waiting (${ELAPSED}s elapsed)"
done

# ── 4. Final status ──────────────────────────────────────────
echo ""
echo "Service Status:"
docker compose ps

echo ""
echo "┌──────────────────────────────────────────────────────┐"
echo "│  All services are up! Access points:                 │"
echo "│                                                      │"
echo "│   Frontend  →  http://localhost:4200                 │"
echo "│   Python AI →  http://localhost:8000                 │"
echo "│   Java API  →  http://localhost:8080                 │"
echo "│   MySQL     →  localhost:3307                        │"
echo "│                                                      │"
echo "│  Useful commands:                                    │"
echo "│   View all logs:    docker compose logs -f           │"
echo "│   Stop everything:  docker compose down              │"
echo "│   Rebuild service:  docker compose up --build <svc>  │"
echo "└──────────────────────────────────────────────────────┘"
