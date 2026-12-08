#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
test -s "$ROOT/README.md"
test -s "$ROOT/VERSION"
test -s "$ROOT/build/config/auto/config"
bash -n "$ROOT/build/build-iso.sh" "$ROOT/build/check-system.sh" "$ROOT/build/clean.sh" "$ROOT/build/config/auto/config" "$ROOT/build/config/auto/clean"
echo "Repository structure and shell syntax checks passed."
