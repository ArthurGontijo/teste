#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Stopping Nginx Proxy..."
cd "$ROOT_DIR/proxy" && docker compose down

echo "Stopping n8n..."
cd "$ROOT_DIR/n8n" && docker compose down

echo "Stopping Evolution API..."
cd "$ROOT_DIR/evolution_api" && docker compose down

echo "All services stopped."
docker ps