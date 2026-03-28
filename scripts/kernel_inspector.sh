#!/bin/bash
# Script 2: Kernel Package Inspector

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}         KERNEL PACKAGE INSPECTOR                           ${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""

KERNEL_VERSION=$(uname -r)
echo -e "${YELLOW}--- CURRENT KERNEL ---${NC}"
echo -e "Running Kernel: ${GREEN}$KERNEL_VERSION${NC}"
echo ""

echo -e "${YELLOW}--- KERNEL HEADERS ---${NC}"
if [ -d "/usr/src/linux-headers-$KERNEL_VERSION" ]; then
    echo -e "${GREEN}✓ Kernel headers are INSTALLED${NC}"
elif [ -d "/usr/src/kernels/$KERNEL_VERSION" ]; then
    echo -e "${GREEN}✓ Kernel headers are INSTALLED${NC}"
else
    echo -e "${RED}✗ Kernel headers are NOT installed${NC}"
fi
echo ""

echo -e "${YELLOW}--- LOADED KERNEL MODULES ---${NC}"
MODULE_COUNT=$(lsmod | wc -l)
echo -e "Total modules loaded: ${GREEN}$((MODULE_COUNT - 1))${NC}"
echo ""

echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}           PHILOSOPHICAL NOTE: THE LINUX KERNEL             ${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""
echo "Started in 1991 by Linus Torvalds"
echo "Today powers 100% of world's top 500 supercomputers"
echo "Philosophy: 'Release early, release often'"
echo ""
echo -e "${BLUE}============================================================${NC}"
