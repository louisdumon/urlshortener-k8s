CLUSTER := shortener
GH_USER := louisdumon

secrets/postgres_password:
	mkdir -p $(@D)
	openssl rand -hex 32 > $@

secrets/ghcr_token:
	@echo "Create $@ with a github classic PAT with (read:packages) access"


cluster:
	@kind get clusters | grep -qx $(CLUSTER) || kind create cluster --name $(CLUSTER) --config cfg-kind.yaml

monitoring: cluster
	helm repo add prometheus-community https://prometheus-community.github.io/helm-charts --force-update
	helm upgrade --install monitoring prometheus-community/kube-prometheus-stack -n monitoring --create-namespace -f cfg-prometheus.yaml

traefik: cluster
	helm repo add traefik https://traefik.github.io/charts --force-update
	helm upgrade --install traefik traefik/traefik -f cfg-traefik.yaml

up: secrets/postgres_password secrets/ghcr_token cluster traefik
	kubectl create secret generic postgres-pass --from-file=postgres_password=secrets/postgres_password --dry-run=client -o yaml | kubectl apply -f -
	kubectl create secret docker-registry ghcr --docker-server=ghcr.io --docker-username=$(GH_USER) --docker-password="$$(cat secrets/ghcr_token)" --dry-run=client -o yaml | kubectl apply -f -
	kubectl apply -f manifests/

down:
	kubectl delete -f manifests/

destroy:
	kind delete cluster --name $(CLUSTER)
	

.PHONY: up down cluster
