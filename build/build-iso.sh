#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT/build"

command -v lb >/dev/null || {
  echo "Erreur : live-build est requis (Debian 13)." >&2
  exit 1
}

cd "$BUILD_DIR"

# Configuration identique à celle du pipeline GitHub Actions.
sudo lb config noauto \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --security false \
  --debootstrap-options "--include=ca-certificates" \
  --firmware-chroot false \
  --debian-installer false \
  --bootappend-live "boot=live components username=jaxon hostname=jaxonos"

sudo lb build

echo "Construction terminée. Vérifie build/live-image-amd64.hybrid.iso"
