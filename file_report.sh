#!/usr/bin/env bash
# Count files and directories in the selected folder.
TARGET="${1:-.}"
if [ ! -d "$TARGET" ]; then
  echo "Error: '$TARGET' is not a directory."
  exit 1
fi
FILES=$(find "$TARGET" -type f | wc -l | tr -d ' ')
DIRS=$(find "$TARGET" -type d | wc -l | tr -d ' ')
echo "Folder report for: $TARGET"
echo "Files: $FILES"
echo "Directories (including target): $DIRS"
