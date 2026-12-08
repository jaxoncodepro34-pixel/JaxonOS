#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT/build"
command -v lb >/dev/null || { echo "live-build is required (Debian 13)." >&2; exit 1; }
cd "$BUILD_DIR"
lb config
sudo lb build
echo "Build finished. Check build/live-image-amd64.hybrid.iso"
