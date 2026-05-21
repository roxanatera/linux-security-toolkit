#!/bin/bash

# ============================================
# network_info.sh
# Displays detailed network information
# Author: Julia Roxana Natera
# ============================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=======================================${NC}"
echo -e "${CYAN}      Linux Network Info Tool          ${NC}"
echo -e "${CYAN}=======================================${NC}"
echo ""

# 1. Hostname
echo -e "${YELLOW}[*] Hostname:${NC}"
hostname
echo ""

# 2. IP Addresses
echo -e "${YELLOW}[*] IP Addresses:${NC}"
ip addr show | grep "inet " | awk '{print $2, $NF}'
echo ""

# 3. Default gateway
echo -e "${YELLOW}[*] Default Gateway:${NC}"
ip route | grep default
echo ""

# 4. DNS Servers
echo -e "${YELLOW}[*] DNS Servers:${NC}"
cat /etc/resolv.conf | grep nameserver
echo ""

# 5. Active connections
echo -e "${YELLOW}[*] Active network connections:${NC}"
ss -tuln
echo ""

# 6. Open ports
echo -e "${RED}[!] Listening ports:${NC}"
ss -tlnp
echo ""

# 7. Firewall status
echo -e "${CYAN}[*] Firewall status (ufw):${NC}"
if command -v ufw &> /dev/null; then
  sudo ufw status
else
  echo "ufw not installed"
fi
echo ""

# 8. Ping test
echo -e "${CYAN}[*] Connectivity test (google.com):${NC}"
ping -c 3 google.com 2>/dev/null && echo -e "${GREEN}[✓] Internet connection OK${NC}" || echo -e "${RED}[✗] No internet connection${NC}"
echo ""

echo -e "${GREEN}[✓] Network info complete.${NC}"
