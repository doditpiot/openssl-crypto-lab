# Author: HAMAILI Ahmed-Imad
# Small shortcuts for running the OpenSSL lab.

.PHONY: demo keys hash sign encrypt clean

demo:
	bash scripts/run_demo.sh

keys:
	bash scripts/01_generate_keys.sh

hash:
	bash scripts/02_hash_file.sh data/message.txt

sign:
	bash scripts/03_sign_and_verify.sh data/message.txt

encrypt:
	bash scripts/04_encrypt_and_decrypt.sh data/message.txt

clean:
	bash scripts/05_clean_outputs.sh
