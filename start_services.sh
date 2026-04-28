#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_FILE="$ROOT_DIR/.env"

if [ ! -f "$ENV_FILE" ]; then
	echo "Missing .env at $ENV_FILE"
	echo "Copy .env.example to .env and fill all values before starting."
	exit 1
fi

docker network create app_network >/dev/null 2>&1 || true

echo "Starting Evolution API..."
cd "$ROOT_DIR/evolution_api" && docker compose --env-file "$ENV_FILE" up -d

echo "Starting n8n..."
cd "$ROOT_DIR/n8n" && docker compose --env-file "$ENV_FILE" up -d

echo "Starting Nginx Proxy..."
cd "$ROOT_DIR/proxy" && docker compose --env-file "$ENV_FILE" up -d nginx certbot

echo "All systems online."
docker ps