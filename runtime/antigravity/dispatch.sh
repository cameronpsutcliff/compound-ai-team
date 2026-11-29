#!/usr/bin/env bash
set -u

# Thin adapter wrapper for Antigravity (including headless `agy -p` runs).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CAOS_RUNTIME_NAME="${CAOS_RUNTIME_NAME:-antigravity}" exec "$SCRIPT_DIR/../generic/dispatch.sh" "$@"
