#!/usr/bin/env bash
set -euo pipefail

echo "=== Realm Status ==="
if command -v realm >/dev/null 2>&1; then
  realm list
else
  echo "realm command not installed."
fi

echo "=== SSSD Service Status ==="
systemctl is-active sssd || true

echo "=== Kerberos Keytab Check ==="
if [[ -f /etc/krb5.keytab ]]; then
  echo "[OK] /etc/krb5.keytab present"
else
  echo "[WARN] /etc/krb5.keytab missing"
  exit 1
fi
