#!/usr/bin/env python3

import hashlib
import time

# Hashvärdet från SSM-utmaningen
target_hash = "724fbb027396e86ab68c116ad40fb9b6ebba09fb"

start_time = time.time()

# Testa samtliga sexsiffriga PIN-koder
for number in range(1000000):
    pin = f"{number:06d}"

    # Första hashningen: MD5
    md5_hash = hashlib.md5(pin.encode()).digest()

    # Andra hashningen: SHA-1
    sha1_hash = hashlib.sha1(md5_hash).hexdigest()

    # Jämför med utmaningens hash
    if sha1_hash == target_hash:
        print(f"PIN found: {pin}")
        print(f"Time: {time.time() - start_time:.2f} seconds")
        break
else:
    print("No matching PIN found.")
