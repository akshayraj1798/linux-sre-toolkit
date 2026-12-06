#!/usr/bin/env bash
set -euo pipefail

CERT_FILE="${1:?Usage: $0 <path-to-pem-cert> [warn_days]}"
WARN_DAYS="${2:-30}"

if [[ ! -f "$CERT_FILE" ]]; then
  echo "Certificate file not found: $CERT_FILE" >&2
  exit 2
fi

END_DATE="$(openssl x509 -enddate -noout -in "$CERT_FILE" | cut -d= -f2)"
END_EPOCH="$(date -d "$END_DATE" +%s)"
NOW_EPOCH="$(date +%s)"
DAYS_LEFT="$(( (END_EPOCH - NOW_EPOCH) / 86400 ))"

echo "Certificate: $CERT_FILE | Expires: $END_DATE | Days left: $DAYS_LEFT"
if [[ "$DAYS_LEFT" -le "$WARN_DAYS" ]]; then
  echo "[ALERT] Certificate expires within ${WARN_DAYS} days"
  exit 1
fi
