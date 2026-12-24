#!/bin/bash
set -e
if [ "$SSH_USER" = "root" ] || [ "${#SSH_PASSWORD}" -lt 12 ]; then
    echo "[ERREUR] mot de passe trop court ou utilisateur root"
    exit 1
fi
id "$SSH_USER" >/dev/null 2>&1 || useradd -m -s /bin/bash "$SSH_USER"
echo "$SSH_USER:$SSH_PASSWORD" | chpasswd
ssh-keygen -A
mkdir -p /run/sshd

cat > /etc/ssh/banner.txt <<'MSG'
# ▼▼▼ ÉCRIS TON MESSAGE ICI ▼▼▼
<h3>Bienvenue sur JONATHAN VPN</h3>
<p>JONATHAN_GCP TEST</p>
# ▲▲▲ FIN DU MESSAGE ▲▲▲
MSG
sed -i '/^# [▼▲]/d' /etc/ssh/banner.txt

cat > /etc/ssh/sshd_config.d/app.conf <<CONF
Port 2022
ListenAddress 127.0.0.1
PermitRootLogin no
AllowUsers $SSH_USER
PasswordAuthentication yes
MaxAuthTries 3
Banner /etc/ssh/banner.txt
CONF
unset SSH_PASSWORD
/usr/sbin/sshd -D -e &
exec node /app/proxy.js
