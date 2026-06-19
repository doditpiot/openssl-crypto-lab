# OpenSSL Crypto Lab

**Author:** HAMAILI Ahmed-Imad

This project is a small command-line lab around common cryptography operations with OpenSSL. It covers file hashing, public/private keys, digital signatures, RSA key wrapping, hybrid encryption and certificate generation.

The original exercise folder contained generated keys, hashes, encrypted files and signature files. This repository keeps the useful workflow and replaces fixed private-key files with reproducible scripts. Private keys are generated locally when the scripts run and are not meant to be committed.

## What this project demonstrates

The project is built around four basic operations:

1. compute a file digest with SHA-256;
2. sign a file with a private RSA key;
3. verify the signature with the matching public key;
4. encrypt a file with a symmetric key, then protect that key with an RSA public key.

This is the same idea used in many real systems: hashing is used to detect changes, signatures prove who produced a file, and hybrid encryption protects data without using RSA directly on large content.

## Project layout

```txt
.
├── data/
│   └── message.txt
├── docs/
│   ├── figures/
│   ├── notes/
│   └── screenshots/
├── keys/
│   ├── private/        # generated locally, ignored by Git
│   └── public/         # generated locally, ignored by Git except .gitkeep
├── results/
│   └── demo-output.txt
├── scripts/
│   ├── 00_check_openssl.sh
│   ├── 01_generate_keys.sh
│   ├── 02_hash_file.sh
│   ├── 03_sign_and_verify.sh
│   ├── 04_encrypt_and_decrypt.sh
│   └── run_demo.sh
└── README.md
```

## Cryptography concepts

### Hashing

A hash function converts data into a fixed-size digest. The same input always gives the same digest, but a small modification in the input produces a different digest.

In this project, SHA-256 is used as the main hash function.

```txt
message.txt -> SHA-256 -> digest
```

Hashing does not hide the file content. It only produces a fingerprint that can be used to detect changes.

![Hashing flow](docs/figures/hashing-flow.png)

### Public and private keys

Asymmetric cryptography uses a key pair:

- the **private key** stays secret;
- the **public key** can be shared.

For signatures, the private key signs and the public key verifies.

For encryption, the public key encrypts a small secret and the private key decrypts it.

### Digital signature

A digital signature is not the same as encryption. A signed file is still readable. The signature proves that the file matches the private key that produced the signature, and that the file was not modified after signing.

The signing flow is:

```txt
file -> SHA-256 digest -> RSA private key -> signature
```

The verification flow is:

```txt
file + signature + RSA public key -> valid or invalid
```

![Digital signature flow](docs/figures/signature-flow.png)

### Hybrid encryption

RSA is not used here to encrypt the whole file directly. Instead, the file is encrypted with AES, then the AES password is encrypted with the receiver public RSA key.

This is more realistic because symmetric encryption is faster and better suited for files.

```txt
file -> AES encryption -> encrypted file
AES password -> RSA public key -> encrypted AES password
```

The receiver uses the private RSA key to recover the AES password and decrypt the file.

![Hybrid encryption flow](docs/figures/hybrid-encryption-flow.png)

## Requirements

You need OpenSSL installed.

On Linux:

```bash
openssl version
```

On Windows, use Git Bash, WSL, or any shell where `openssl` is available.

## Quick run

From the project root:

```bash
bash scripts/run_demo.sh
```

This will:

1. check OpenSSL;
2. generate RSA key pairs;
3. create a self-signed certificate;
4. hash the sample message;
5. sign and verify the message;
6. test that verification fails after modifying the message;
7. encrypt the message;
8. decrypt it back and compare the result.

The generated outputs are written to `build/`.

A successful run looks like this:

![Demo output](docs/screenshots/terminal-demo.png)

## Step-by-step usage

### 1. Check OpenSSL

```bash
bash scripts/00_check_openssl.sh
```

### 2. Generate keys

```bash
bash scripts/01_generate_keys.sh
```

Generated files:

```txt
keys/private/sender_private.pem
keys/public/sender_public.pem
keys/private/receiver_private.pem
keys/public/receiver_public.pem
keys/public/receiver_certificate.pem
```

Private keys are ignored by Git.

### 3. Hash a file

```bash
bash scripts/02_hash_file.sh data/message.txt
```

Outputs:

```txt
build/hashes/message.sha256.txt
build/hashes/message.sha256.bin
build/hashes/message.sha1.txt
```

SHA-1 is kept only as a comparison with older exercises. SHA-256 should be preferred.

### 4. Sign and verify

```bash
bash scripts/03_sign_and_verify.sh data/message.txt
```

Expected output:

```txt
Signature verification: OK
Tampered file verification: failed as expected
```

Outputs:

```txt
build/signatures/message.sig
build/signatures/verification.txt
build/signatures/tampered_message.txt
```

### 5. Encrypt and decrypt

```bash
bash scripts/04_encrypt_and_decrypt.sh data/message.txt
```

Outputs:

```txt
build/encrypted/message.enc
build/encrypted/aes_password.enc
build/decrypted/message.decrypted.txt
```

If the decrypted file matches the source file, the script prints:

```txt
Decryption check: OK
```

## Generated keys and Git

The repository intentionally ignores generated private keys and build outputs:

```gitignore
keys/private/*
build/*
```

The scripts generate fresh keys locally. This avoids committing private material to a public repository.

## Notes about the original files

The uploaded exercise folder contained files such as `JDkey.pem`, `JDpubKey.pem`, `Rcert.pem`, `Rkey.pem`, `SignedFile.sig`, `digest.bin` and encrypted outputs. They match the same topics covered here: RSA keys, public keys, certificates, digests, signatures and encrypted files.

The repository does not reuse the original private keys. It keeps the workflow and regenerates the cryptographic material when needed.

## Repository name

Suggested repository name:

```txt
openssl-crypto-lab
```

Suggested GitHub description:

```txt
OpenSSL command-line lab covering SHA-256 hashing, RSA key pairs, digital signatures, certificate generation and hybrid file encryption.
```
