#!/bin/bash

# ============================================
# check_permissions.sh
# Checks for dangerous file permissions on the system
# Author: Julia Roxana Natera
# ============================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}=======================================${NC}"
echo -e "${CYAN}   Linux Permission Security Checker   ${NC}"
echo -e "${CYAN}=======================================${NC}"
echo ""

# 1. Files with SUID bit set
echo -e "${YELLOW}[!] Files with SUID bit set:${NC}"
find / -perm -4000 -type f 2>/dev/null
echo ""

# 2. Files with SGID bit set
echo -e "${YELLOW}[!] Files with SGID bit set:${NC}"
find / -perm -2000 -type f 2>/dev/null
echo ""

# 3. World-writable files (dangerous)
echo -e "${RED}[!] World-writable files (dangerous):${NC}"
find / -perm -o+w -type f -not -path "/proc/*" -not -path "/sys/*" 2>/dev/null
echo ""

# 4. Files with no owner
echo -e "${RED}[!] Files with no owner:${NC}"
find / -nouser -not -path "/proc/*" 2>/dev/null
echo ""

# 5. Check /etc/passwd permissions
echo -e "${CYAN}[*] Checking /etc/passwd permissions:${NC}"
ls -la /etc/passwd
echo ""

# 6. Check /etc/shadow permissions
echo -e "${CYAN}[*] Checking /etc/shadow permissions:${NC}"
ls -la /etc/shadow
echo ""

echo -e "${GREEN}[✓] Permission check complete.${NC}"
