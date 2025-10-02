# Exercice Final — CI/CD

## Utilisation
1. Rendre scripts exécutables :
   chmod +x scripts/*.sh docker/entrypoint.sh

2. Générer clés, lancer conteneurs :
   ./scripts/setup-containers.sh

3. Tester Ansible :
   ansible -i ansible/inventory/dev.ini all -m ping
   ansible -i ansible/inventory/prod.ini all -m ping

## CI/CD
- Ajouter `DEPLOY_SSH_KEY` (clé privée) dans GitHub Secrets.
- Push `dev` ou `Projectfinal` → déploiement sur DEV
- Push `main` → déploiement sur PROD
