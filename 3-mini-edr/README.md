\# Övning 3 – AV/EDR Malware Test



\## Syfte

Syftet med övningen är att testa hur Windows Defender upptäcker och hanterar en känd virussignatur med hjälp av EICAR, som är en ofarlig testfil.



\## Körning av skripten

Python-skriptet skapar testfilen, beräknar dess SHA-256-hash och genererar en länk till VirusTotal.



`python av-test.py`



PowerShell-skriptet hämtar logghändelser från Windows Defender.



`.\\get-telemetry.ps1`



\## Resultat

Windows Defender upptäckte testfilen och placerade den i karantän.



\- Hotnamn: Virus:DOS/EICAR\_Test\_File

\- Allvarlighetsgrad: Allvarlig

\- Åtgärd: Karantän

\- Event ID 1116: Detektion av hot

\- Event ID 1117: Vidtagen åtgärd



Vid kontroll av hashvärdet i VirusTotal flaggades filen av 64 av 66 säkerhetsmotorer.



Testet visar att realtidsskyddet fungerade som förväntat.



\## Dokumentation

!\[Testresultat](dump.png)

