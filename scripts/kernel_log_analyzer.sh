#!/bin/bash
# Script 4: Kernel Log Analyzer

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}         KERNEL LOG ANALYZER                                 ${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""

if command -v dmesg > /dev/null; then
    echo -e "${GREEN}Using dmesg for kernel logs${NC}"
else
    echo -e "${RED}Error: Cannot access kernel logs${NC}"
    exit 1
fi

KEYWORD=${1:-"error"}
COUNT=0
dmesg > /tmp/kernel_logs.txt

while IFS= read -r line; do
    if echo "$line" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < /tmp/kernel_logs.txt

echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}SUMMARY${NC}"
echo -e "${BLUE}============================================================${NC}"
echo -e "Keyword '${YELLOW}$KEYWORD${NC}' found: ${RED}$COUNT${NC} times"
echo ""

if [ $COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ No $KEYWORD entries found. Kernel appears healthy!${NC}"
else
    echo -e "${YELLOW}⚠ $COUNT $KEYWORD entries found.${NC}"
fi

rm /tmp/kernel_logs.txt
echo -e "${BLUE}============================================================${NC}"
