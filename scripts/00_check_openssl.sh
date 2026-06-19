#!/usr/bin/env bash
set -euo pipefail

# Author: HAMAILI Ahmed-Imad
# Checks that OpenSSL is available before running the lab scripts.

if ! command -v openssl >/dev/null 2>&1; then
  echo "OpenSSL was not found in PATH. Install OpenSSL or run this from Git Bash/WSL." >&2
  exit 1
fi

echo "OpenSSL detected: $(openssl version)"
