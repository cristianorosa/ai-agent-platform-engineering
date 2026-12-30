#!/usr/bin/env sh
set -eu
: "${DATABASE_URL:?DATABASE_URL required}"
: "${1:?Usage: restore.sh backup.dump}"
pg_restore --clean --if-exists --no-owner --dbname="$DATABASE_URL" "$1"
echo "Restore completed; run integrity and smoke checks."
