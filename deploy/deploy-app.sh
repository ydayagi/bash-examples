#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/app.env"
source "$SCRIPT_DIR/../lib/common.sh"

APP_VERSION="${1:?Usage: $0 <version>}"

ensure_dir "$APP_DIR"
ensure_dir "$LOG_DIR"

apt-get update
apt-get install -y python3 python3-venv

cd "$APP_DIR"
curl -fsSL -o app.tar.gz "https://releases.example.com/$APP_NAME/$APP_VERSION.tar.gz"
tar -xzf app.tar.gz

python3 -m venv venv
./venv/bin/pip install -r requirements.txt

systemctl enable --now "$APP_NAME"
