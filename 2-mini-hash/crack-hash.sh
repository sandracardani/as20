#!/bin/bash

# Standardinställningar
HASH_FILE="${1:-my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"
HASH_TYPE="0"
ATTACK_MODE="3"

# Kontrollera att Hashcat är installerat
if ! command -v hashcat &> /dev/null; then
    echo "ERROR: Hashcat är inte installerat!"
    exit 1
fi

echo "=== MD5 Hash Cracker ==="
hashcat --version

echo "[*] Startar Hashcat..."

# Kör Hashcat
hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3

# Visa knäckta testlösenord
echo "[*] Resultat:"
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show
