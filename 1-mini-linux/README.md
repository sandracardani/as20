# Övning 1 – Linux RECON Tool

## Om uppgiften

I den här övningen har jag skapat ett Bash-script som samlar in information om användare, system, hårdvara och nätverk i Linux.

Syftet är att få en bättre förståelse för Linux-kommandon, scripting, automatisering och hur systeminformation kan användas ur ett säkerhetsperspektiv.

## Vilken information samlas in?

| Kategori | Information |
|---|---|
| Användare | Användarkonton, behörigheter, login shells och aktiva sessioner. |
| System | Kernelversion, systemarkitektur, sudo-version och Linuxdistribution. |
| Hårdvara | CPU-sårbarheter, nätverkshårdvara, lagringsenheter och filsystem. |
| Nätverk | Nätverksinterface, IP-adresser, lyssnande portar och routingtabeller. |

## Hur man kör scriptet

Gör scriptet körbart:

`chmod +x script.sh`

Kör scriptet:

`./script.sh`

Spara resultatet i en textfil:

`./script.sh > data.txt`

Spara resultat och felmeddelanden i separata filer:

`./script.sh > data.txt 2> errors.txt`

## Testmiljö

Jag har testat scriptet i två virtuella Linuxmiljöer i VirtualBox:

- Kali Linux Rolling
- Metasploitable 2 (Ubuntu 8.04)

Eftersom Metasploitable 2 använder en äldre version av Linux fungerade inte alla kommandon som i Kali. Jag behövde därför anpassa scriptet och lägga till alternativa lösningar.

## Problem och lösningar

| Problem | Lösning |
|---|---|
| `sudo --version` fungerade inte. | Bytte till `sudo -V`. |
| `/etc/os-release` saknades. | Använde `/etc/lsb-release` eller `/etc/issue`. |
| Information om CPU-sårbarheter saknades. | Lade till ett meddelande om att informationen inte är tillgänglig. |
| `lspci -k` fungerade inte. | Använde `lspci` som alternativ. |
| Kommandot `lsblk` saknades. | Använde `/proc/partitions` och `df -h`. |

## Resultat från testkörning

Efter anpassningarna kunde jag köra scriptet i båda Linuxmiljöerna utan rapporterade felmeddelanden.

Nedan visas resultatet från en testkörning i Kali Linux.

![Testresultat](dump.png)

## Reflektion

Under övningen har jag fått en bättre förståelse för hur man kan automatisera insamling av systeminformation med hjälp av Bash.

Jag har även fått öva på felsökning och lärt mig att samma kommandon inte alltid fungerar i olika Linuxmiljöer.

Ur ett säkerhetsperspektiv kan informationen som samlas in användas för att identifiera exempelvis sårbarheter, onödiga tjänster, öppna portar och felaktiga behörigheter. Samtidigt kan informationen vara användbar för en angripare.

Det är därför viktigt att kontrollera innehållet i de genererade textfilerna innan de delas med andra.

Metasploitable 2 testades i ett isolerat virtuellt nätverk.

## Vad jag har lärt mig

- Bash scripting och Linux-kommandon.
- Automatiserad insamling av systeminformation.
- Villkorssatser och alternativa lösningar.
- Anpassning till olika Linuxdistributioner.
- Felsökning av script.
- Omdirigering av resultat och felmeddelanden.
- Konfigurering av virtuella nätverk.
- Filöverföring mellan Linuxmiljöer.

## Bonus 2 – SSH-signering

Jag konfigurerade SSH-signering med Ed25519 för
att kunna signera och verifiera mina Git-commits.

För signeringen skapade jag ett separat nyckelpar,
utan att ändra min befintliga autentiseringsnyckel.

## Skapad av

Sandra Cardani

IT- och cybersäkerhetsspecialist, 2026.

## Bonus 1 – LinPEAS

Jag körde LinPEAS som vanlig användare i Kali Linux för att undersöka potentiella säkerhetsbrister och felkonfigurationer.

Jag valde två kontroller från LinPEAS och anpassade dem till mitt eget skript:

- `find /usr/bin /usr/sbin -type f -perm -4000` – identifierar SUID-filer (rad 23657 i LinPEAS).
- `getcap -r /usr/bin /usr/sbin` – identifierar program med Linux Capabilities (rad 24008 i LinPEAS).

Vid testkörning identifierades 28 SUID-filer och två program med särskilda Linux Capabilities.

Fynden innebär inte automatiskt att systemet är sårbart, men kan vara relevanta vid en säkerhetsgranskning.

AI användes som stöd vid kodanpassning, testning och dokumentation.

**Källa:** https://github.com/peass-ng/PEASS-ng/tree/master/linPEAS

SSH-signering är aktiverad lokalt för AS20-repot.
