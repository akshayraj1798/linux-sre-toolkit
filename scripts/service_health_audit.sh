#!/usr/bin/env bash
set -euo pipefail

DISK_THRESHOLD="${1:-85}"
CRITICAL_SERVICES=("sshd" "chronyd" "firewalld")
EXIT_CODE=0

echo "=== Systemd Failed Units ==="
systemctl --failed --no-pager || true

echo "=== Critical Service Check ==="
for svc in "${CRITICAL_SERVICES[@]}"; do
  if systemctl is-active --quiet "$svc"; then
    echo "[OK] $svc is active"
  else
    echo "[FAIL] $svc is NOT active"
    EXIT_CODE=1
  fi
done

echo "=== Filesystem Usage (Threshold: ${DISK_THRESHOLD}%) ==="
while read -r usage mountpoint; do
  pct="${usage%%%}"
  if [[ "$pct" -ge "$DISK_THRESHOLD" ]]; then
    echo "[WARN] ${mountpoint} is at ${usage}"
    EXIT_CODE=1
  fi
done < <(df -P -x tmpfs -x devtmpfs | awk 'NR>1 {print $5, $6}')

exit "$EXIT_CODE"
