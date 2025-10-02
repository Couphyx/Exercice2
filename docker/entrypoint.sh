#!/usr/bin/env bash
set -e
if [ ! -f /etc/ssh/ssh_host_rsa_key ]; then
  ssh-keygen -A
fi

# créer le dossier .ssh
mkdir -p /home/devuser/.ssh
chown -R devuser:root /home/devuser/.ssh
chmod 700 /home/devuser/.ssh

exec /usr/sbin/sshd -D
