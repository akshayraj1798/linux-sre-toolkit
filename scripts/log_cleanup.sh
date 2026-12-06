#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:?Usage: $0 <log_dir> [retention_days]}"
RETENTION_DAYS="${2:-30}"
APPLY="${APPLY:-false}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Directory does not exist: $TARGET_DIR" >&2
  exit 2
fi

if [[ "$APPLY" == "true" ]]; then
  echo "Removing *.log files older than ${RETENTION_DAYS} days in ${TARGET_DIR}..."
  find "$TARGET_DIR" -type f -name "*.log" -mtime "+${RETENTION_DAYS}" -print -delete
else
  echo "[DRY RUN] Files that would be removed (set APPLY=true to delete):"
  find "$TARGET_DIR" -type f -name "*.log" -mtime "+${RETENTION_DAYS}" -print
fi
