#!/bin/bash
set -euo pipefail

ENV_FILE="${ENV_FILE:-.env.development}"

docker compose --env-file "$ENV_FILE" ps

# Basic service health probes (host-level)
if command -v curl >/dev/null 2>&1; then
  curl -fsS http://localhost:8000/health/ >/dev/null
  curl -fsS http://localhost:9000/ >/dev/null
  curl -fsS http://localhost:3000/ >/dev/null
else
  echo "curl not found; skipping HTTP validation checks"
fi

echo "Validation complete"