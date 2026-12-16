#!/bin/bash

set -e

cd "$(dirname "$0")/.."

mkdir -p backups

BACKUP_FILE="backups/database-$(date +%Y%m%d-%H%M%S).sql"

echo "Starting database backup..."

docker compose exec -T db sh -c \
'mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --single-transaction --all-databases' \
> "$BACKUP_FILE"

echo "Backup completed: $BACKUP_FILE"
