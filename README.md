**Déploie le raccourcisseur d'URL, Postgres et Adminer sur un cluster Kubernetes local (kind).**

<img src="https://skillicons.dev/icons?i=kubernetes,docker" width="84" alt="Stack">

<img src="./docs/titles/manifestes.svg" width="100%" alt="Manifestes">

| Fichier | Objets |
|---|---|
| `shortener.yaml` | Deployment, Service, Ingress |
| `db.yaml` | Deployment, Service, PersistentVolumeClaim |
| `adminer.yaml` | Deployment, Service, Ingress |
| `config.yaml` | ConfigMap |

<img src="./docs/titles/choix.svg" width="100%" alt="Choix">

- La base a une PersistentVolumeClaim de 1Gi pour garder les données si le pod redémarre
- Traefik est installé avec Helm et sert d'Ingress controller
- Les secrets sont créés par `make up` depuis `secrets/`, ils ne sont jamais dans les manifestes
- L'image est pull depuis GHCR avec un secret `docker-registry`

Le projet complet est présenté dans [urlshortener-infra](https://github.com/louisdumon/urlshortener-infra).
