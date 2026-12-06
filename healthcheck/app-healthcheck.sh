#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/app.env"
source "$SCRIPT_DIR/../lib/common.sh"

if ! wait_for_port "localhost" "$APP_PORT"; then
    echo "App is not listening on port $APP_PORT" >&2
    exit 1
fi

curl -fsS "http://localhost:$APP_PORT/health" > /dev/null
