#!/bin/bash
# recon.sh - Reconhecimento básico do alvo no laboratório
# Uso: ./recon.sh 192.168.56.101

ALVO="$1"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  echo "Exemplo: $0 192.168.56.101"
  exit 1
fi

echo "[*] Testando conectividade com $ALVO ..."
ping -c 2 "$ALVO" || { echo "[!] Alvo inacessivel. Verifique a rede host-only."; exit 1; }

echo "[*] Varredura de servicos (FTP, HTTP, SMB) em $ALVO ..."
nmap -sV -p 21,80,139,445 "$ALVO"

echo "[*] Enumeracao de usuarios SMB ..."
nmap --script smb-enum-users -p 445 "$ALVO"

echo "[+] Reconhecimento concluido."
