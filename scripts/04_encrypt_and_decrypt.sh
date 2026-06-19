#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Demonstrates hybrid encryption.
# The file is encrypted with AES-256-CBC. The AES password is encrypted with the receiver RSA public key.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INPUT_FILE="${1:-$ROOT_DIR/data/message.txt}"
RECEIVER_PUBLIC="$ROOT_DIR/keys/public/receiver_public.pem"
RECEIVER_PRIVATE="$ROOT_DIR/keys/private/receiver_private.pem"
OUT_DIR="$ROOT_DIR/build/encrypted"
DEC_DIR="$ROOT_DIR/build/decrypted"

if [ ! -f "$INPUT_FILE" ]; then
  echo "Input file not found: $INPUT_FILE" >&2
  exit 1
fi

if [ ! -f "$RECEIVER_PUBLIC" ] || [ ! -f "$RECEIVER_PRIVATE" ]; then
  echo "Receiver keys not found. Run scripts/01_generate_keys.sh first." >&2
  exit 1
fi

mkdir -p "$OUT_DIR" "$DEC_DIR"

AES_PASSWORD="$OUT_DIR/aes_password.txt"
AES_PASSWORD_ENC="$OUT_DIR/aes_password.enc"
AES_PASSWORD_RECOVERED="$DEC_DIR/aes_password.recovered.txt"
ENCRYPTED_FILE="$OUT_DIR/message.enc"
DECRYPTED_FILE="$DEC_DIR/message.decrypted.txt"

openssl rand -base64 48 > "$AES_PASSWORD"

openssl enc -aes-256-cbc -salt -pbkdf2 -iter 200000 \
  -in "$INPUT_FILE" \
  -out "$ENCRYPTED_FILE" \
  -pass file:"$AES_PASSWORD"

openssl pkeyutl -encrypt \
  -pubin \
  -inkey "$RECEIVER_PUBLIC" \
  -in "$AES_PASSWORD" \
  -out "$AES_PASSWORD_ENC" \
  -pkeyopt rsa_padding_mode:oaep \
  -pkeyopt rsa_oaep_md:sha256

openssl pkeyutl -decrypt \
  -inkey "$RECEIVER_PRIVATE" \
  -in "$AES_PASSWORD_ENC" \
  -out "$AES_PASSWORD_RECOVERED" \
  -pkeyopt rsa_padding_mode:oaep \
  -pkeyopt rsa_oaep_md:sha256

openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 \
  -in "$ENCRYPTED_FILE" \
  -out "$DECRYPTED_FILE" \
  -pass file:"$AES_PASSWORD_RECOVERED"

if cmp -s "$INPUT_FILE" "$DECRYPTED_FILE"; then
  echo "Decryption check: OK"
else
  echo "Decryption check failed" >&2
  exit 1
fi

echo "Encrypted file: $ENCRYPTED_FILE"
echo "Encrypted AES password: $AES_PASSWORD_ENC"
echo "Decrypted file: $DECRYPTED_FILE"
