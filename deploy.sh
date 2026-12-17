#!/usr/bin/env bash
set -e
main() {
cd ~/apps/Based-repo-for-deploiement-on-vps

if [ ! -f .env ]; then
    echo "ERREUR : fichier .env introuvable"
    exit 1
fi


  git pull
  docker compose build
  docker compose up -d
  docker compose restart nginx
  sleep 10

if ! curl -f http://127.0.0.1:7700/auth; then
    echo "ERREUR : l'API ne répond pas"
    docker compose logs --tail 30 api
    exit 1
fi

docker image prune -f
echo "Déploiement terminé"
}

main

 