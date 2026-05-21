#!/bin/bash

# ============================================
# user_audit.sh
# Audits users, groups and their permissions
# Author: Julia Roxana Natera
# ============================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=======================================${NC}"
echo -e "${CYAN}        Linux User Audit Tool          ${NC}"
echo -e "${CYAN}=======================================${NC}"
echo ""

# 1. Current user
echo -e "${YELLOW}[*] Current user:${NC}"
whoami
echo ""

# 2. All users on the system
echo -e "${YELLOW}[*] All users on the system:${NC}"
cut -d: -f1 /etc/passwd
echo ""

# 3. Users with login shell (real users)
echo -e "${YELLOW}[*] Users with login shell:${NC}"
grep -E "/bin/bash|/bin/sh|/bin/zsh" /etc/passwd | cut -d: -f1
echo ""

# 4. Users with sudo privileges
echo -e "${RED}[!] Users with sudo privileges:${NC}"
getent group sudo | cut -d: -f4
echo ""

# 5. All groups
echo -e "${YELLOW}[*] All groups:${NC}"
cut -d: -f1 /etc/group
echo ""

# 6. Groups of current user
echo -e "${CYAN}[*] Groups of current user:${NC}"
groups
echo ""

# 7. Last logins
echo -e "${YELLOW}[*] Last logins:${NC}"
last -n 10
echo ""

# 8. Failed login attempts
echo -e "${RED}[!] Failed login attempts:${NC}"
lastb -n 10 2>/dev/null || echo "No failed logins or insufficient permissions"
echo ""

# 9. Currently logged in users
echo -e "${CYAN}[*] Currently logged in users:${NC}"
who
echo ""

# 10. Check for empty passwords
echo -e "${RED}[!] Accounts with empty passwords:${NC}"
sudo awk -F: '($2 == "") {print $1}' /etc/shadow 2>/dev/null || echo "Need root permissions"
echo ""

echo -e "${GREEN}[✓] User audit complete.${NC}"
