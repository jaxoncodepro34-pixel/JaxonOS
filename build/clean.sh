#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")"
sudo lb clean --purge
