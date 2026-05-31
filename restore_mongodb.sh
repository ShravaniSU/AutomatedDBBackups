#!/bin/bash

set -e

RESTORE_DIR="$HOME/restore"

mkdir -p "$RESTORE_DIR"

LATEST_FILE=$(aws s3 ls "s3://$R2_BUCKET_NAME" \
--endpoint-url "$R2_ENDPOINT_URL" \
| sort | tail -n 1 | awk '{print $4}')

aws s3 cp \
"s3://$R2_BUCKET_NAME/$LATEST_FILE" \
"$RESTORE_DIR/$LATEST_FILE" \
--endpoint-url "$R2_ENDPOINT_URL"

tar -xzf "$RESTORE_DIR/$LATEST_FILE" -C "$RESTORE_DIR"

cat "$RESTORE_DIR/projectdb.dump" | \
docker exec -i mongodb mongorestore \
--archive \
--drop

echo "Database restored successfully"