#!/bin/bash
echo ""
echo ""
echo "==========================================="
echo "           LINUX RECON TOOL"
echo "==========================================="
echo "  Author: Sandra"
echo "  Project: Applied Scripting"
echo "  Task: System &  Network Enumeration"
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
sudo --version | grep "Sudo ver"

echo ""
# Visar operativsystemets namn och distribution
echo "Operating System & Distribution:"
cat /etc/os-release | grep "^PRETTY_NAME"

echo ""
echo ""
echo " ~~ HARDWARE ENUMERATION ~~"
echo ""
# Visar typer av processorsårbarheter som kärnan rapporterar
echo "CPU Vulnerabilities:"
cat /proc/cpuinfo | grep "^bugs"

echo ""
# Identifierar Ethernet-nätverkskort och tillhörande drivrutiner
echo "Network Hardware & Drivers:"
lspci -k | grep -i -A 3 "ethernet"

echo ""
# Visar lagringsenheter, partitioner och filsystem
echo "Storage Devices & File Systems:"
lsblk -f 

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
echo ""
echo "==========================================="
echo "       SYSTEM ENUMERATION COMPLETED"
echo "==========================================="
echo " Completed: $(date)"
echo "==========================================="
echo ""
echo ""
echo ""
