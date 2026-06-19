#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Generates local RSA key pairs used for signatures and hybrid encryption.
# Private keys are generated locally and should not be committed.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRIVATE_DIR="$ROOT_DIR/keys/private"
PUBLIC_DIR="$ROOT_DIR/keys/public"

mkdir -p "$PRIVATE_DIR" "$PUBLIC_DIR"

SENDER_PRIVATE="$PRIVATE_DIR/sender_private.pem"
SENDER_PUBLIC="$PUBLIC_DIR/sender_public.pem"
RECEIVER_PRIVATE="$PRIVATE_DIR/receiver_private.pem"
RECEIVER_PUBLIC="$PUBLIC_DIR/receiver_public.pem"
RECEIVER_CERT="$PUBLIC_DIR/receiver_certificate.pem"

openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out "$SENDER_PRIVATE" 2>/dev/null
openssl rsa -in "$SENDER_PRIVATE" -pubout -out "$SENDER_PUBLIC" 2>/dev/null

openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out "$RECEIVER_PRIVATE" 2>/dev/null
openssl rsa -in "$RECEIVER_PRIVATE" -pubout -out "$RECEIVER_PUBLIC" 2>/dev/null

openssl req -x509 -new -key "$RECEIVER_PRIVATE" -days 3650 -out "$RECEIVER_CERT" \
  -subj "/C=FR/ST=Bourgogne-Franche-Comte/L=Montbeliard/O=Crypto Lab/OU=Security/CN=Receiver Certificate" 2>/dev/null

echo "Generated sender key pair:"
echo "  $SENDER_PRIVATE"
echo "  $SENDER_PUBLIC"
echo "Generated receiver key pair and certificate:"
echo "  $RECEIVER_PRIVATE"
echo "  $RECEIVER_PUBLIC"
echo "  $RECEIVER_CERT"
