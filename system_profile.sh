#!/usr/bin/env bash
# Prints a basic system profile. Works in Git Bash; some fields vary by OS.
echo "===== SYSTEM PROFILE ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Current directory: $(pwd)"
echo "Bash version: $BASH_VERSION"
echo "Operating system:"
uname -a
echo "Home directory: $HOME"
echo "Available disk space (if supported):"
df -h . 2>/dev/null || echo "Disk information is not available in this terminal."
echo "===== END PROFILE ====="
