#!/usr/bin/env sh
set -eu
: "${DATABASE_URL:?DATABASE_URL required}"
OUT="${1:-backup-$(date -u +%Y%m%dT%H%M%SZ).dump}"
pg_dump "$DATABASE_URL" --format=custom --file="$OUT"
echo "Backup created: $OUT"
