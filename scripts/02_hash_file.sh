#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Computes SHA-256 and SHA-1 digests for a selected file.
# SHA-256 is the preferred digest. SHA-1 is kept only for comparison.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INPUT_FILE="${1:-$ROOT_DIR/data/message.txt}"
OUT_DIR="$ROOT_DIR/build/hashes"

if [ ! -f "$INPUT_FILE" ]; then
  echo "Input file not found: $INPUT_FILE" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
BASE_NAME="$(basename "$INPUT_FILE")"

openssl dgst -sha256 "$INPUT_FILE" | tee "$OUT_DIR/$BASE_NAME.sha256.txt"
openssl dgst -sha256 -binary "$INPUT_FILE" > "$OUT_DIR/$BASE_NAME.sha256.bin"
openssl dgst -sha1 "$INPUT_FILE" | tee "$OUT_DIR/$BASE_NAME.sha1.txt"

echo "Hash files written to $OUT_DIR"
