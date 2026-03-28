#!/bin/bash
# Script 5: Kernel Manifesto Generator

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

clear
echo -e "${BLUE}============================================================${NC}"
echo -e "${GREEN}         KERNEL INSPIRED MANIFESTO GENERATOR                ${NC}"
echo -e "${BLUE}============================================================${NC}"
echo ""
echo "Answer these questions to generate your open-source manifesto"
echo ""

read -p "1. What does 'open source' mean to you? " MEANING
read -p "2. What open-source tool do you rely on most? " TOOL
read -p "3. What would you build and share freely? " BUILD
read -p "4. One word to describe the open-source community: " COMMUNITY

DATE=$(date "+%B %d, %Y")
USER=$(whoami)
KERNEL=$(uname -r)
HOST=$(hostname)

OUTPUT_FILE="../docs/manifesto_${USER}_$(date +%Y%m%d).txt"

mkdir -p ../docs

cat > "$OUTPUT_FILE" << EOF2
============================================================
              MY OPEN SOURCE MANIFESTO
         Inspired by the Linux Kernel Community
============================================================

Date: $DATE
Author: $USER
System: $HOST
Kernel: $KERNEL

--- MY OPEN SOURCE PHILOSOPHY ---

$MEANING

--- MY DEPENDENCE ON OPEN SOURCE ---

Every day, I rely on '$TOOL' and countless other open-source
tools.

--- MY PLEDGE TO THE COMMUNITY ---

The open-source community is '$COMMUNITY'.

I commit to building and sharing '$BUILD' freely with the world.

--- MY COMMITMENT ---

I pledge to:
• Use open-source software where possible
• Share my code and knowledge
• Help newcomers to open source
• Contribute back to projects I use

I stand on the shoulders of giants - Torvalds, Stallman, and
thousands of unnamed contributors.

============================================================
Generated on: $DATE
============================================================
EOF2

echo -e "${GREEN}✓ Manifesto saved to: $OUTPUT_FILE${NC}"
echo ""
cat "$OUTPUT_FILE"
