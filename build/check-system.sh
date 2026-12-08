#!/usr/bin/env bash
set -Eeuo pipefail
[[ "$(dpkg --print-architecture)" == amd64 ]] || { echo "JaxonOS currently targets amd64." >&2; exit 1; }
. /etc/os-release
[[ "${VERSION_CODENAME:-}" == trixie ]] || { echo "Build on Debian 13 Trixie." >&2; exit 1; }
for cmd in lb debootstrap xorriso; do command -v "$cmd" >/dev/null || { echo "Missing command: $cmd" >&2; exit 1; }; done
echo "Build host checks passed."
