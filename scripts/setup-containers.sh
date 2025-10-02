#!/usr/bin/env bash
set -e
./scripts/gen-keys.sh
mkdir -p docker/host_dev_ssh docker/host_prod_ssh
PUBKEY=$(cat scripts/keys/id_rsa.pub)
echo "$PUBKEY" > docker/host_dev_ssh/authorized_keys
echo "$PUBKEY" > docker/host_prod_ssh/authorized_keys
chmod 600 docker/host_dev_ssh/authorized_keys docker/host_prod_ssh/authorized_keys
echo "Starting containers..."
docker-compose up -d --build
sleep 5
echo "Testing SSH to serveur-dev (port 2222):"
ssh -o StrictHostKeyChecking=no -i scripts/keys/id_rsa -p 2222 devuser@localhost 'echo ok dev' || echo "fail dev"
echo "Testing SSH to serveur-prod (port 2200):"
ssh -o StrictHostKeyChecking=no -i scripts/keys/id_rsa -p 2200 devuser@localhost 'echo ok prod' || echo "fail prod"
echo "Containers ready."
