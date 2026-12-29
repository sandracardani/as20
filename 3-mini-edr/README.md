# Övning 3 – AV/EDR Malware Test

## Syfte

Syftet med övningen är att testa hur Windows Defender upptäcker och hanterar en känd virussignatur med hjälp av EICAR, som är en ofarlig testfil.

## Körning av skripten

Python-skriptet skapar testfilen, beräknar dess SHA-256-hash och genererar en länk till VirusTotal.

```bash
python av-test.py
```

PowerShell-skriptet hämtar logghändelser från Windows Defender.

```powershell
.\get-telemetry.ps1
```

## Resultat

Windows Defender upptäckte testfilen och placerade den i karantän.

- Hotnamn: Virus:DOS/EICAR_Test_File
- Allvarlighetsgrad: Allvarlig
- Åtgärd: Karantän
- Event ID 1116: Detektion av hot
- Event ID 1117: Vidtagen åtgärd

Vid kontroll av hashvärdet i VirusTotal flaggades filen av 64 av 66 säkerhetsmotorer.

Testet visar att realtidsskyddet fungerade som förväntat.

## Dokumentation

![Testresultat](dump.png)

## Bonus 1 – VirusTotal Hash Lookup med API

Jag skapade skriptet `vt-lookup.py` för att automatisera uppslagning av SHA-256-hashar i VirusTotal.

Skriptet validerar hashvärdet, hämtar analysstatistik via API och hanterar vanliga fel. API-nyckeln läses in från miljövariabeln `VT_API_KEY` och sparas inte i koden.

### Användning

API-nyckeln behöver först anges i miljövariabeln VT_API_KEY.

`python3 vt-lookup.py <SHA-256>`

### Testresultat

- Giltig EICAR-hash: 65 detektioner, exit-kod 0.
- Ogiltig och okänd hash: exit-kod 1.
- Saknad och ogiltig API-nyckel: exit-kod 1.
- Simulerad HTTP 429: exit-kod 1.

Samtliga tester gav förväntat resultat.

AI användes som stöd vid framtagning av koden, testning och dokumentation. Jag granskade koden och genomförde testerna själv i Kali Linux.
