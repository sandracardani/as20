#!/bin/bash
echo ""
echo ""
echo "==========================================="
echo "           LINUX RECON TOOL"
echo "==========================================="
echo "  Author: Sandra"
echo "  Project: Applied Scripting"
echo "  Task: System & Network Enumeration"
echo "==========================================="
echo ""
echo ""
echo ""
echo " ~~ USER ENUMERATION ~~"
echo ""
# Användar-ID, grupp-ID och grupptillhörigheter
echo "User Identity & Privileges:"
id

echo ""
# Användarkonton med inloggningsskal
echo "User Accounts & Login Shells:"
cat /etc/passwd | grep "sh$"

echo "" 

# Inloggade användare, inloggningstid, inaktivitetstid & process-ID
echo "Active User Sessions:"
who -uH

echo ""
echo ""
echo " ~~ SYSTEM INFORMATION ~~"
echo ""
# Kernelversion, systemnamn och arkitektur
echo " Kernel & System Architecture:"
uname -a

echo ""   
# Visar installerad version av sudo
echo "Sudo Version:"
sudo -V | grep "Sudo ver"

echo ""
# Visar operativsystemets namn och distribution
echo "Operating System & Distribution:"
if [ -f /etc/os-release ]; then
    grep "^PRETTY_NAME" /etc/os-release
elif [ -f /etc/lsb-release ]; then
    cat /etc/lsb-release
else 
    cat /etc/issue
fi

echo ""
echo ""
echo " ~~ HARDWARE ENUMERATION ~~"
echo ""
# Visar typer av processorsårbarheter som kärnan rapporterar
echo "CPU Vulnerabilities:"
if grep -q "^bugs" /proc/cpuinfo; then
   grep "^bugs" /proc/cpuinfo
else
   echo "CPU vulnerability information unavailable"
fi

echo ""
# Identifierar Ethernet-nätverkskort och tillhörande drivrutiner
echo "Network Hardware & Drivers:"
if lspci -k >/dev/null 2>&1; then
     lspci -k | grep -i -A 3 "ethernet"
else 
     lspci | grep -i "ethernet"
fi

echo ""
# Visar lagringsenheter, partitioner och filsystem
echo "Storage Devices & File Systems:"
if command -v lsblk >/dev/null 2>&1; then
    lsblk -f 
else
    cat /proc/partitions
    df -h
fi

echo ""
echo ""
echo " ~~ NETWORK ENUMERATION ~~"
echo ""
# Visar närverksinterface, MAC-adresser och IP-adresser
echo "Network Interfaces & IP Addresses:"
ifconfig -a

echo ""
# Visar lyssnande TCP- och UDP-portar
 echo "Listening Ports & Network Services:"
ss -tuln

echo ""
# Visar routingtabell och Default Gateway
echo "Routing Table & Default Gateway:"
ip route

echo ""
echo " ~~ SECURITY ENUMERATION ~~"
echo ""

# Identifierar SUID-filer
# Källa: linpeas.sh, rad 23657 (anpassat kommando)
echo "SUID Files:"
find /usr/bin /usr/sbin -type f -perm -4000 2>/dev/null

echo ""

# Identifierar program med Linux Capabilities
# Källa: linpeas.sh, rad 24008 (anpassat kommando)
echo "Linux Capabilities:"
if command -v getcap >/dev/null 2>&1; then
    getcap -r /usr/bin /usr/sbin 2>/dev/null
else
    echo "getcap is not available"
fi
echo ""
echo ""
echo "==========================================="
echo "       SYSTEM ENUMERATION COMPLETED"
echo "==========================================="
echo " Completed: $(date)"
echo "==========================================="
echo ""
echo ""
echo ""
