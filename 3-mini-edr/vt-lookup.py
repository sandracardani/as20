import os
import re
import sys
import json
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

# Kontrollera SHA-256-hash
if len(sys.argv) != 2 or not re.fullmatch(r"[a-fA-F0-9]{64}", sys.argv[1]):
    print("Usage: python3 vt-lookup.py <SHA-256>")
    sys.exit(1)

file_hash = sys.argv[1]

# Läs API-nyckeln från miljövariabeln
api_key = os.getenv("VT_API_KEY")

if not api_key:
    print("Error: VT_API_KEY is missing.")
    sys.exit(1)

# Skapa API-förfrågan
url = f"https://www.virustotal.com/api/v3/files/{file_hash}"
request = Request(url, headers={"x-apikey": api_key})

try:
    with urlopen(request, timeout=20) as response:
        data = json.load(response)

    stats = data["data"]["attributes"]["last_analysis_stats"]

    print("\n--- VirusTotal Results ---")
    print("Malicious:", stats["malicious"])
    print("Suspicious:", stats["suspicious"])
    print("Harmless:", stats["harmless"])
    print("Undetected:", stats["undetected"])

except HTTPError as error:
    if error.code == 404:
        print("Hash not found in VirusTotal.")
    elif error.code in (401, 403):
        print("Invalid API key or access denied.")
    elif error.code == 429:
        print("API rate limit exceeded.")
    else:
        print("HTTP error:", error.code)
    sys.exit(1)

except (URLError, TimeoutError):
    print("Could not connect to VirusTotal.")
    sys.exit(1)
