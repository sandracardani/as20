# Övning 2 – MD5 Hash Cracker

## Om uppgiften

I den här övningen har jag arbetat med hashning, lösenordsgenerering och lösenordsknäckning med hjälp av Python, Bash och Hashcat.

Syftet är att få en bättre förståelse för lösenordssäkerhet och hur olika faktorer påverkar hur svårt ett lösenord är att knäcka.

## Password Policy

- Längd: 11 tecken
- Tillåtna tecken: siffror 0–9
- Antal lösenord: 10
- Hashalgoritm: MD5
- Slumpgenerering: secrets

Jag har bytt ut random mot secrets eftersom secrets använder en kryptografiskt säker slumpgenerering,
vilket gör lösenorden svårare att förutse.

## Filer

- `safe-hash.py` – genererar slumpmässiga lösenord och deras MD5-hashvärden.
- `my_passwords.txt` – innehåller mina 10 genererade hashvärden.
- `crack-hash.sh` – automatiserar körningen av Hashcat.
- `test-result.png` – skärmdump från min egen testkörning.

## Hur man kör scripten

Generera 10 hashvärden:

`python3 safe-hash.py > my_passwords.txt`

Gör Bash-scriptet körbart:

`chmod +x crack-hash.sh`

Kör scriptet:

`./crack-hash.sh`

## Resultat från egen testkörning

Jag testade mitt script i Kali Linux och lyckades knäcka samtliga 10 lösenord.

- Antal knäckta lösenord: 10/10
- Tidsåtgång: 16 minuter och 28 sekunder
- Attackmetod: Mask attack

![Testresultat](test-result.png)

## Reflektion

Trots att lösenorden bestod av 11 slumpmässigt genererade siffror lyckades Hashcat knäcka samtliga.

Det visar att säker slumpgenerering inte är tillräckligt för att skydda mot brute force. Även lösenordets längd, teckenuppsättning och vilken hashfunktion som används har betydelse.

MD5 är en snabb hashfunktion och bör därför inte användas för lösenordslagring. Ett säkrare alternativ är exempelvis Argon2id med salt.

## Crack Challenge
-Utfört av: Patric
-Datum: 2026-12-19

![Pwned](pwned.png)
*Alla 10 lösenord knäcktes. Testa och göra ett starkare nästa gång!*

## Bonus 1 – SSM-PIN2

Jag undersökte utmaningens JavaScript-kod med hjälp av webbläsarens utvecklarverktyg och identifierade att variabelnamnen för MD5 och SHA-1 var omkastade.

Jag skapade Python-skriptet `ssm-pin2.py` som testar sexsiffriga PIN-koder genom att först utföra MD5-hashning och därefter SHA-1-hashning.

### Användning

`python3 ssm-pin2.py`

### Testresultat

- Antal möjliga kombinationer: 1 000 000.
- Tidsåtgång: 0,94 sekunder.
- Rätt PIN-kod identifierades utan hårdkodat facit.
- Resultatet verifierades på SSM:s hemsida där CTF-flaggan visades.

Övningen visar att upprepad hashning inte nödvändigtvis ger tillräckligt skydd när sökutrymmet är begränsat.

AI användes som stöd vid analys av källkoden, framtagning av skriptet och dokumentation. Jag genomförde testningen och verifierade resultatet själv.

## Bonus 2.2 – Yescrypt och John the Ripper

Syftet med övningen är att undersöka hur lösenord skyddas med yescrypt och hur svaga lösenord kan identifieras genom ett ordlistetest.

Jag skapade ett Python-skript, `yescrypt-test.py`, som:

- Kontrollerar att John the Ripper och RockYou finns tillgängliga.
- Validerar indata och identifierar yescrypt-hashar.
- Extraherar användarnamn och hash.
- Skapar tillfälliga arbetsfiler.
- Kör John the Ripper och visar resultatet.
- Rensar tillfälliga filer automatiskt.

### Analys av hash

- Algoritm: `$y$` (yescrypt)
- Parametrar: `j9T`
- Salt: 22 tecken
- Digest: 43 tecken

### Testning

Testningen genomfördes i Kali Linux med ett syntetiskt testkonto. John lyckades identifiera testlösenordet. Felhantering testades även med saknat argument, saknad fil och tom fil.

Jag testade även unshadow med syntetiska passwd- och shadow-filer. Resultatet verifierades genom kontroll av användarnamn, algoritm och antal fält.

Av säkerhets- och integritetsskäl användes inga riktiga användarkonton eller lösenord från systemets shadow-fil.

### AI-användning

ChatGPT användes som stöd vid kodstruktur, felsökning och förståelse av yescrypt. Jag genomförde själv testerna i Kali och kontrollerade resultaten.
