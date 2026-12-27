#!/usr/bin/env bash
set -euo pipefail

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

if [ "$(id -u)" -ne 0 ]; then
    echo "Run this script as root, for example: sudo ./scripts/build.sh" >&2
    exit 1
fi

if ! command -v lb >/dev/null 2>&1; then
    echo "live-build is missing. Install it with: sudo apt install live-build" >&2
    exit 1
fi

lb config
lb build 2>&1 | tee build.log
