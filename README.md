Déploie le raccourcisseur d'URL, Postgres et Adminer sur un cluster Kubernetes local (kind), avec Traefik en entrée et un volume persistant pour la base.

Pour le lancer: créer `secrets/ghcr_token` avec un PAT GitHub classic (`read:packages`), puis `make up`. `make down` supprime les ressources, `make destroy` supprime le cluster.

Le projet complet est présenté dans [urlshortener-infra](https://github.com/louisdumon/urlshortener-infra).
