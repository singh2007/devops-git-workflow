#!/usr/bin/env bash
set -euo pipefail

APP_NAME="${APP_NAME:-DevOps-Health-Monitor}"
ENV_NAME="${ENVIRONMENT:-local}"
DISK_WARN_THRESHOLD="${DISK_WARN_THRESHOLD:-85}"
LOG_DIR="logs"
LOG_FILE="${LOG_FILE:-${LOG_DIR}/health.log}"

mkdir -p "$LOG_DIR"

TIMESTAMP="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
HOSTNAME_VAL="$(hostname)"
DISK_USAGE="$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')"

STATUS="OK"
if [ "$DISK_USAGE" -ge "$DISK_WARN_THRESHOLD" ]; then
  STATUS="WARN"
fi

LOG_LINE="[$TIMESTAMP] app=$APP_NAME env=$ENV_NAME host=$HOSTNAME_VAL root_disk_pct=${DISK_USAGE}% status=$STATUS"
echo "$LOG_LINE"
echo "$LOG_LINE" >> "$LOG_FILE"