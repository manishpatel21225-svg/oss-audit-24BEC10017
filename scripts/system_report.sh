#!/bin/bash
# Script 1: System Identity Report
# Displays detailed system and kernel information

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear
echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}         LINUX KERNEL SYSTEM IDENTITY REPORT                ${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""

# Kernel Information
echo -e "${YELLOW}--- KERNEL INFORMATION ---${NC}"
echo -e "Kernel Version      : ${GREEN}$(uname -r)${NC}"
echo -e "Kernel Name         : $(uname -s)"
echo -e "Machine Architecture: $(uname -m)"
echo -e "Operating System    : $(uname -o)"
echo ""

# Distribution Information
echo -e "${YELLOW}--- DISTRIBUTION INFORMATION ---${NC}"
if [ -f /etc/os-release ]; then
    echo -e "Distribution        : ${GREEN}$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f2)${NC}"
elif [ -f /etc/fedora-release ]; then
    echo -e "Distribution        : ${GREEN}$(cat /etc/fedora-release)${NC}"
else
    echo -e "Distribution        : $(uname -s)"
fi
echo -e "Hostname            : $(hostname)"
echo -e "Current User        : $(whoami)"
echo -e "Home Directory      : $HOME"
echo ""

# System Status
echo -e "${YELLOW}--- SYSTEM STATUS ---${NC}"
echo -e "System Uptime       : $(uptime -p | sed 's/up //')"
echo -e "System Load         : $(uptime | awk -F'load average:' '{print $2}')"
echo -e "Current Date/Time   : $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# Memory Information
echo -e "${YELLOW}--- MEMORY INFORMATION ---${NC}"
echo -e "Total Memory        : $(free -h | grep Mem | awk '{print $2}')"
echo -e "Available Memory    : $(free -h | grep Mem | awk '{print $7}')"
echo -e "Used Memory         : $(free -h | grep Mem | awk '{print $3}')"
echo ""

# Disk Information
echo -e "${YELLOW}--- DISK INFORMATION ---${NC}"
echo -e "Disk Usage          : $(df -h / | awk 'NR==2 {print $5 " used, " $4 " free"}')"
echo ""

# License Information
echo -e "${YELLOW}--- OPEN SOURCE LICENSE ---${NC}"
echo -e "${GREEN}The Linux Kernel is licensed under GNU General Public License v2 (GPLv2)${NC}"
echo ""
echo "The Four Freedoms:"
echo "  1. Freedom to run the program for any purpose"
echo "  2. Freedom to study and modify the source code"
echo "  3. Freedom to redistribute copies"
echo "  4. Freedom to distribute modified versions"
echo ""

echo -e "${BLUE}============================================================${NC}"
