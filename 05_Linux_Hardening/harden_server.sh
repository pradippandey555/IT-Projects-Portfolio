#!/bin/bash
# Ubuntu Server Hardening Script (CIS Benchmark based)

echo "[*] Updating System..."
apt update && apt upgrade -y

echo "[*] Creating Admin User..."
adduser admin_user
usermod -aG sudo admin_user

echo "[*] Configuring Firewall (UFW)..."
ufw default deny incoming
ufw default allow outgoing
ufw allow 2222/tcp  # Custom SSH port
ufw allow 80/tcp
ufw allow 443/tcp
ufw enable

echo "[*] Hardening SSH..."
sed -i 's/#Port 22/Port 2222/' /etc/ssh/sshd_config
sed -i 's/PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config
sed -i 's/PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
systemctl restart sshd

echo "[*] Installing Fail2Ban..."
apt install fail2ban -y
cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
systemctl restart fail2ban

echo "[+] Server Hardening Complete."
