#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL to capture.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR for screenshot evidence.}"
: "${RUNTIME_DIR:?RUNTIME_DIR must point to the worker runtime scripts.}"

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed mkdir -p "$CAPTURE_DIR"
run_timed env \
  CAPTURE_URL="$CAPTURE_URL" \
  CAPTURE_DIR="$CAPTURE_DIR" \
  CAPTURE_STRICT=1 \
  CAPTURE_READY_SELECTOR='#grid .plot:first-child' \
  node "$RUNTIME_DIR/scripts/default-capture.mjs"
