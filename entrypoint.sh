#!/bin/bash
set -e

# Genera smb.conf interpolando el usuario
envsubst < /smb.conf.template > /etc/samba/smb.conf

# Crea el usuario si no existe
if ! id "$SMB_USER" &>/dev/null; then
    useradd -M -s /usr/sbin/nologin "$SMB_USER"
fi

# Establece la contraseña del usuario de sistema
echo "$SMB_USER:$SMB_PASS" | chpasswd

# Añade el usuario a samba y establece la contraseña
(echo "$SMB_PASS"; echo "$SMB_PASS") | smbpasswd -a -s "$SMB_USER"
smbpasswd -e "$SMB_USER"

# Verifica permisos de la carpeta compartida
chown "$SMB_USER":"$SMB_USER" /smb || true
chmod 0777 /smb

exec "$@"
