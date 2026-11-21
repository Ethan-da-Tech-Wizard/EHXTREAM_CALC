#!/usr/bin/env bash
# ==============================================================================
# launch.sh - Launcher for EHXTREAM_CALC (Extreme Scientific & Graphing Calculator)
# ==============================================================================
set -euo pipefail

PORT="${PORT:-8086}"
HOST="${HOST:-127.0.0.1}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================================="
echo " Starting Extreme Calculator (Scientific, Graphing & Geometry)"
echo " Target: http://${HOST}:${PORT}"
echo "=================================================================="

exec python3 -m http.server "${PORT}" --bind "${HOST}" --directory "${DIR}"
