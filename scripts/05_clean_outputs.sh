#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Removes local demo outputs and generated keys.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

find "$ROOT_DIR/build" -mindepth 1 ! -name ".gitkeep" -exec rm -rf {} +
find "$ROOT_DIR/keys/private" -mindepth 1 ! -name ".gitkeep" -exec rm -rf {} +
find "$ROOT_DIR/keys/public" -mindepth 1 ! -name ".gitkeep" -exec rm -rf {} +

echo "Generated outputs and local keys removed."
