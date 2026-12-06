#!/bin/bash
# Kept bash from wait_for_port() in lib/common.sh (retry loop).
set -euo pipefail

host="$1"
port="$2"

for i in $(seq 1 30); do
    if nc -z "$host" "$port" 2>/dev/null; then
        exit 0
    fi
    sleep 2
done

echo "Nothing is listening on $host:$port" >&2
exit 1
