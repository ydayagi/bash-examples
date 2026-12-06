#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/app.env"
source "$SCRIPT_DIR/../lib/common.sh"

DB_NAME="${1:-$APP_NAME}"
BACKUP_DIR="/var/backups/$APP_NAME"
RETENTION_DAYS=30

ensure_dir "$LOG_DIR"
ensure_dir "$BACKUP_DIR"

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_${TIMESTAMP}.sql.gz"

log "Starting backup of $DB_NAME"

sudo -u postgres pg_dump "$DB_NAME" | gzip > "$BACKUP_FILE"
chmod 600 "$BACKUP_FILE"

find "$BACKUP_DIR" -name "${DB_NAME}_*.sql.gz" -mtime +"$RETENTION_DAYS" -delete

log "Backup completed: $BACKUP_FILE"
