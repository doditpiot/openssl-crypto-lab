#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Signs a file with the sender private key and verifies it with the sender public key.
# The script also tests a modified copy to show that verification fails after changes.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INPUT_FILE="${1:-$ROOT_DIR/data/message.txt}"
PRIVATE_KEY="$ROOT_DIR/keys/private/sender_private.pem"
PUBLIC_KEY="$ROOT_DIR/keys/public/sender_public.pem"
OUT_DIR="$ROOT_DIR/build/signatures"

if [ ! -f "$INPUT_FILE" ]; then
  echo "Input file not found: $INPUT_FILE" >&2
  exit 1
fi

if [ ! -f "$PRIVATE_KEY" ] || [ ! -f "$PUBLIC_KEY" ]; then
  echo "Sender keys not found. Run scripts/01_generate_keys.sh first." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
SIGNATURE_FILE="$OUT_DIR/message.sig"
TAMPERED_FILE="$OUT_DIR/tampered_message.txt"
VERIFY_LOG="$OUT_DIR/verification.txt"

openssl dgst -sha256 -sign "$PRIVATE_KEY" -out "$SIGNATURE_FILE" "$INPUT_FILE"

if openssl dgst -sha256 -verify "$PUBLIC_KEY" -signature "$SIGNATURE_FILE" "$INPUT_FILE" > "$VERIFY_LOG" 2>&1; then
  echo "Signature verification: OK"
else
  echo "Signature verification failed" >&2
  cat "$VERIFY_LOG" >&2
  exit 1
fi

cp "$INPUT_FILE" "$TAMPERED_FILE"
echo "Modified after signature." >> "$TAMPERED_FILE"

if openssl dgst -sha256 -verify "$PUBLIC_KEY" -signature "$SIGNATURE_FILE" "$TAMPERED_FILE" >> "$VERIFY_LOG" 2>&1; then
  echo "Tampered file verification unexpectedly succeeded" >&2
  exit 1
else
  echo "Tampered file verification: failed as expected"
fi

echo "Signature file written to $SIGNATURE_FILE"
