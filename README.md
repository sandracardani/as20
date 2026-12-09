# Linux RECON Tool

**Applied Scripting | IT & Cybersecurity**

Developed by Sandra Cardani

## Project Overview

Linux RECON Tool is a Bash script developed for local system enumeration in Linux environments. The tool collects information about users, operating systems, hardware and network configurations.

The purpose of this project is to develop practical skills in Bash scripting, system enumeration, troubleshooting and cybersecurity.

## Example Output

The screenshot below demonstrates the Linux RECON Tool running in Kali Linux.

![Linux RECON Tool - Example Output](dump.png)

## Features

The script collects system information across four main categories:

| Category | Information collected |
|---|---|
| User Enumeration | User identity, privileges, user accounts, login shells and active sessions |
| System Information | Kernel version, system architecture, sudo version and Linux distribution |
| Hardware Enumeration | CPU vulnerabilities, network hardware, storage devices and file systems |
| Network Enumeration | Network interfaces, IP addresses, listening ports and routing tables |

## Usage

Make the script executable:

```bash
chmod +x script.sh
```

Run the script:

```bash
./script.sh
```

Save the output to a text file:

```bash
./script.sh > data.txt
```

Save standard output and error messages separately:

```bash
./script.sh > data.txt 2> errors.txt
```

## Compatibility

The script has been tested in two virtual Linux environments using Oracle VirtualBox:

- Kali GNU/Linux Rolling
- Metasploitable 2 (Ubuntu 8.04)

Conditional statements and fallback solutions were implemented to improve compatibility between modern and legacy Linux systems.

| Compatibility issue | Implemented solution |
|---|---|
| Unsupported `sudo --version` option | Replaced with `sudo -V` |
| Missing `/etc/os-release` | Alternative distribution information using `/etc/lsb-release` or `/etc/issue` |
| Missing CPU vulnerability information | Informational message when information is unavailable |
| Unsupported `lspci -k` option | Alternative `lspci` command |
| Missing `lsblk` command | `/proc/partitions` and `df -h` |

The script was successfully executed in both test environments without reported error messages.

## Security Considerations

The script is intended for educational purposes and authorized local system enumeration.

Metasploitable 2 was tested in an isolated virtual network.

Generated output files may contain sensitive system information and should not be publicly shared without reviewing their contents.

## Learning Outcomes

- Bash scripting
- Linux system enumeration
- Conditional statements and fallback solutions
- Cross-distribution compatibility
- Troubleshooting and debugging
- Output redirection
- Virtual network configuration
- File transfer between Linux environments

## Author

**Sandra Cardani**

IT & Cybersecurity Specialist Student

2026
