#!/bin/bash
set -euo pipefail

ENV_FILE="${ENV_FILE:-.env.development}"
COMPOSE="docker compose --env-file ${ENV_FILE}"

infra_services=(db redis)
app_services=(backend dashboard storefront)
all_services=("${infra_services[@]}" "${app_services[@]}")

shutdown() {
  echo "Stopping services..."
  $COMPOSE down
}

trap shutdown INT TERM

echo "Starting infrastructure: ${infra_services[*]}"
$COMPOSE up -d --build "${infra_services[@]}"

echo "Starting applications: ${app_services[*]}"
$COMPOSE up -d --build "${app_services[@]}"

echo "Streaming logs (Ctrl+C to stop)..."
$COMPOSE logs -f "${all_services[@]}"
