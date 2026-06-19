#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Runs the full OpenSSL lab from key generation to encryption/decryption.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

bash "$ROOT_DIR/scripts/00_check_openssl.sh"
bash "$ROOT_DIR/scripts/01_generate_keys.sh"
bash "$ROOT_DIR/scripts/02_hash_file.sh" "$ROOT_DIR/data/message.txt"
bash "$ROOT_DIR/scripts/03_sign_and_verify.sh" "$ROOT_DIR/data/message.txt"
bash "$ROOT_DIR/scripts/04_encrypt_and_decrypt.sh" "$ROOT_DIR/data/message.txt"

echo "Full demo completed. Check the build/ folder for generated files."
