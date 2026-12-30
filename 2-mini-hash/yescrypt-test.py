#!/usr/bin/env python3

import argparse
import sys
import shutil
import tempfile
import subprocess
from pathlib import Path

parser = argparse.ArgumentParser(
    description="Yescrypt password security lab"
)
parser.add_argument("shadow_file", help="Synthetic shadow test file")
args = parser.parse_args()

wordlist = Path("/usr/share/wordlists/rockyou.txt")

# Kontrollera beroenden
if not shutil.which("john"):
    sys.exit("Error: John the Ripper is missing.")

if not wordlist.is_file():
    sys.exit("Error: Wordlist not found.")

# Läs testfilen
try:
    lines = Path(args.shadow_file).read_text().splitlines()
except (OSError, UnicodeError):
    sys.exit("Error: Could not read input file.")

# Validera syntetiska testposter
for line in lines:
    fields = line.split(":")

    if len(fields) != 9:
        sys.exit("Error: Invalid shadow format.")

    if fields[0] != "testuser":
        sys.exit("Error: Only synthetic testuser data is allowed.")

    if not fields[1].startswith("$y$"):
        sys.exit("Error: Expected a yescrypt hash.")

    print("Username:", fields[0])
    print("Algorithm: yescrypt")

if not lines:
    sys.exit("Error: Input file is empty.")

# Skapa en tillfällig arbetsfil
with tempfile.TemporaryDirectory() as temp_dir:
    work_file = Path(temp_dir) / "test-hashes.txt"

    records = []

    for line in lines:
        fields = line.split(":")
        records.append(f"{fields[0]}:{fields[1]}")

    work_file.write_text("\n".join(records) + "\n")
    work_file.chmod(0o600)

    print("Temporary test file created.")
    pot_file = Path(temp_dir) / "test.pot"

    subprocess.run([
        "john",
        "--format=crypt",
        f"--wordlist={wordlist}",
        f"--pot={pot_file}",
        str(work_file)
    ], check=True)

    subprocess.run([
        "john",
        "--show",
        "--format=crypt",
        f"--pot={pot_file}",
        str(work_file)
    ], check=True)

print("Temporary files removed.")
