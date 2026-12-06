[![ShellCheck](https://github.com/akshayraj1798/linux-sre-toolkit/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/akshayraj1798/linux-sre-toolkit/actions/workflows/shellcheck.yml)

# Linux SRE Operations Toolkit

A collection of clean, idempotent, ShellCheck-validated Bash scripts built for day-to-day Linux administration, incident triage, and proactive maintenance across RHEL and enterprise Linux fleets.

## Included Scripts

| Script | Purpose |
| :--- | :--- |
| `scripts/service_health_audit.sh` | Audits critical `systemd` units, disk usage thresholds, and failed units in one pass. |
| `scripts/cert_expiry_check.sh` | Inspects local PEM certificates or remote TLS endpoints and exits non-zero when nearing expiry. |
| `scripts/log_cleanup.sh` | Safely compresses or purges aged log files with a default dry-run mode. |
| `scripts/sssd_ad_check.sh` | Verifies Active Directory domain join status, SSSD health, and Kerberos ticket readiness. |

## Usage Examples

```bash
# Audit services and disk thresholds (default 85%)
./scripts/service_health_audit.sh 85

# Dry-run log cleanup for logs older than 30 days
./scripts/log_cleanup.sh /var/log/app 30

# Apply log cleanup
APPLY=true ./scripts/log_cleanup.sh /var/log/app 30
```
