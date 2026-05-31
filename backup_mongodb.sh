#!/bin/bash

set -e

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="$HOME/backups"

mkdir -p "$BACKUP_DIR"

docker exec mongodb sh -c 'mongodump --db projectdb --archive' \
> "$BACKUP_DIR/projectdb.dump"

tar -czf "$BACKUP_DIR/projectdb-$TIMESTAMP.tar.gz" \
-C "$BACKUP_DIR" projectdb.dump

aws s3 cp \
"$BACKUP_DIR/projectdb-$TIMESTAMP.tar.gz" \
"s3://$R2_BUCKET_NAME/" \
--endpoint-url "$R2_ENDPOINT_URL"

rm -f "$BACKUP_DIR/projectdb.dump"

echo "Backup uploaded successfully: projectdb-$TIMESTAMP.tar.gz"