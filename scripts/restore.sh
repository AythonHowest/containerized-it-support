#!/bin/bash

set -e

cd "$(dirname "$0")/.."

if [ -z "$1" ]; then
    echo "Usage: ./scripts/restore.sh <backup-file>"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "Backup file not found: $1"
    exit 1
fi

echo "WARNING: This will import the selected SQL backup."
read -r -p "Continue? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Restore cancelled."
    exit 0
fi

docker compose exec -T db sh -c \
'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD"' \
< "$1"

echo "Restore completed."
