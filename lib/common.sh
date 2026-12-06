#!/bin/bash
# Shared helper functions, sourced by the root scripts.

ensure_dir() {
    local dir="$1"
    mkdir -p "$dir"
}

log() {
    local msg="$1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $msg"
}

wait_for_port() {
    local host="$1"
    local port="$2"
    local i
    for i in $(seq 1 30); do
        if nc -z "$host" "$port" 2>/dev/null; then
            return 0
        fi
        sleep 2
    done
    return 1
}
