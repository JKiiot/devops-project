#!/bin/bash
# Back up a folder into a dated .tar.gz and keep only the last 5
set -e

SOURCE="$1"
DEST=~/backups
KEEP=5

log() {
    echo "$(date '+%F %T') $1"
}

# 1. Guard: check the argument
if [ -z "$SOURCE" ]; then
    echo "Usage: $0 <folder-to-back-up>"
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    log "ERROR: folder $SOURCE does not exist"
    exit 1
fi

# 2. Create the backup
mkdir -p "$DEST"
NAME="backup-$(basename "$SOURCE")-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$DEST/$NAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"
log "Created $DEST/$NAME"

# 3. Keep only the newest $KEEP backups
COUNT=0
for FILE in $(ls -t "$DEST"/backup-*.tar.gz); do
    COUNT=$((COUNT + 1))
    if [ $COUNT -gt $KEEP ]; then
        rm "$FILE"
        log "Deleted old backup $FILE"
    fi
done

log "Done. Backups kept: $(ls "$DEST"/backup-*.tar.gz | wc -l)"

