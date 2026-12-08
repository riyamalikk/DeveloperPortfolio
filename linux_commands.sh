#!/usr/bin/env bash
# Demonstrates common shell commands in a safe project directory.
echo "===== CURRENT LOCATION ====="
pwd
echo "===== USER ====="
whoami
echo "===== DATE ====="
date
echo "===== FILES ====="
ls -la
echo "===== DIRECTORY TREE (fallback: ls) ====="
if command -v tree >/dev/null 2>&1; then
  tree -L 2
else
  find . -maxdepth 2 -print
fi
echo "===== DISK USAGE ====="
df -h . 2>/dev/null || echo "df is not available in this environment."
echo "===== END ====="
