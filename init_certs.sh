#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_FILE="$ROOT_DIR/.env"

if [ ! -f "$ENV_FILE" ]; then
  echo "Missing .env at $ENV_FILE"
  echo "Copy .env.example to .env and fill all values before requesting certificates."
  exit 1
fi

# shellcheck disable=SC1090
source "$ENV_FILE"

if [ -z "${LETSENCRYPT_EMAIL:-}" ] || [ -z "${EVOLUTION_DOMAIN:-}" ] || [ -z "${N8N_DOMAIN:-}" ]; then
  echo "LETSENCRYPT_EMAIL, EVOLUTION_DOMAIN and N8N_DOMAIN must be set in .env"
  exit 1
fi

docker network create app_network >/dev/null 2>&1 || true

cd "$ROOT_DIR/proxy"

echo "Starting nginx in HTTP mode for ACME challenge..."
docker compose --env-file "$ENV_FILE" up -d nginx

echo "Requesting certificates..."
docker compose --env-file "$ENV_FILE" run --rm certbot certonly \
  --webroot -w /var/www/certbot \
  --email "$LETSENCRYPT_EMAIL" --agree-tos --no-eff-email \
  -d "$EVOLUTION_DOMAIN" -d "$N8N_DOMAIN"

echo "Reloading nginx with certificates..."
docker compose --env-file "$ENV_FILE" restart nginx

echo "Certificates created and nginx reloaded."
