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

## Bonus 3.2 – GitHub Actions CI Pipeline

Jag skapade en CI-pipeline med ClamAV som automatiskt skannar repot efter skadlig kod vid push och pull request till main.

Workflow-filen finns i `.github/workflows/malware-scan.yml`.

### Säkerhetsåtgärder

- Automatisk installation av ClamAV och uppdatering av virussignaturer.
- Automatisk skanning av repots filer.
- Begränsad läsbehörighet för workflow.
- Ruleset som kräver pull request och godkänd ClamAV-kontroll innan merge till main.

### Testresultat

| Test | Resultat |
|---|---|
| Skanning utan testfil | Godkänd, exit-kod 0 |
| Skanning med EICAR-testfil | Underkänd, exit-kod 1 |
| Detektion av Eicar-Test-Signature | Verifierad |
| Blockering av merge | Verifierad |

Vid testningen skannades 72 filer och en testfil identifierades. Testet genomfördes i en separat branch med den ofarliga EICAR-testfilen.

Pull request #3 stängdes utan merge och testbranchen togs bort. Historiken över både lyckade och misslyckade körningar finns kvar under Actions på GitHub.

### AI-användning

ChatGPT användes som stöd vid konfiguration av workflow, ruleset och testning. Jag genomförde själv konfigurationen och verifierade resultaten i GitHub.
