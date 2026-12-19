# Kontroll av operativsystem

import platform 
import hashlib
import time

system = platform.system()

if system == "Windows":
    print("Windows upptäckt. Skriptet fortsätter.")

elif system == "Linux":
    print("Linux upptäckt. Skriptet är avsett för Windows.")
    exit()

elif system == "Darwin":
    print("macOS upptäckt. Skriptet är avsett för Windows.")
    exit()

else:
    print(f"Okänt operativsystem ({system}). Avbryter.")
    exit()

# Definiera EICAR-testets signatur
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Beräkna SHA-256
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()

# Skriv ut hashvärde och VirusTotal-länk
print(f"[*] EICAR SHA-256: {sha256_hash}")
print(f"[*] VirusTotal: https://www.virustotal.com/gui/file/{sha256_hash}")

# Skapa EICAR-testfil
filnamn = "AV-TEST-NOT-DANGEROUS.txt"

try:
    with open(filnamn, "w") as f:
        f.write(eicar_str)

    print("[*] Testfil skapad.")

except OSError as e:
    print(f"[!] Testfilen kunde inte skrivas: {e}")


# Vänta på antivirusets respons
time.sleep(3)

# Kontrollera testfilens innehåll
try:
    with open(filnamn, "r") as f:
        fil_innehåll = f.read()

    if fil_innehåll == eicar_str:
        print("[!] Testfilen finns kvar och är oförändrad.")
    else:
        print("[!] Filens innehåll har förändrats.")

except OSError as e:
    print(f"[!] Testfilen kunde inte läsas: {e}")
