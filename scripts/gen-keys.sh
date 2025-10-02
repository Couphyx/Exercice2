#!/usr/bin/env bash
set -e
OUTDIR=./scripts/keys
mkdir -p "$OUTDIR"
if [ -f "$OUTDIR/id_rsa" ]; then
  echo "La clé existe déjà: $OUTDIR/id_rsa"
  exit 0
fi
ssh-keygen -t rsa -b 4096 -f "$OUTDIR/id_rsa" -N "" -C "cicd@local"
echo "Clés générées dans $OUTDIR"
