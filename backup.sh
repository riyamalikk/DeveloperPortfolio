#!/usr/bin/env bash
# Create a compressed, timestamped backup of a folder.
set -e
SOURCE="${1:-Linux}"
if [ ! -d "$SOURCE" ]; then
  echo "Error: folder '$SOURCE' does not exist."
  echo "Usage: bash ShellScripts/backup.sh <folder>"
  exit 1
fi
mkdir -p backups
STAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE="backups/backup_${STAMP}.tar.gz"
tar -czf "$ARCHIVE" "$SOURCE"
echo "Backup created: $ARCHIVE"
