# tandoor-helm

Helm chart for Tandoor Recipes adapted from the official Docker Compose setup.

## What this chart deploys

- Tandoor web container (`vabene1111/recipes`)
- Single PostgreSQL container (`postgres:16-alpine`)
- Persistent volumes for PostgreSQL data, static files, and media files
- Traefik Ingress defaults with optional cert-manager TLS via ClusterIssuer
- Docker Compose style environment configuration split into ConfigMap + Secret

## Required values

You can provide these explicitly, or let the chart generate them:

- `tandoor.secrets.secretKey`

If omitted, the chart will generate the value and store it in the created Secret.
On upgrades, existing values are preserved.

If you already have a secret containing `SECRET_KEY` and `POSTGRES_PASSWORD`, set:

- `tandoor.existingSecret`

## Postgres credential management

The chart now manages all `POSTGRES_*` runtime values internally:

- `POSTGRES_HOST` and `POSTGRES_PORT` are derived from chart resources.
- `POSTGRES_DB`, `POSTGRES_USER`, and `POSTGRES_PASSWORD` are generated and stored in the chart Secret.

To retrieve generated values:

```bash
kubectl get secret <release>-tandoor-helm-env -o jsonpath='{.data.POSTGRES_DB}' | base64 -d
kubectl get secret <release>-tandoor-helm-env -o jsonpath='{.data.POSTGRES_USER}' | base64 -d
kubectl get secret <release>-tandoor-helm-env -o jsonpath='{.data.POSTGRES_PASSWORD}' | base64 -d
```

## Full configuration

All configuration options from the Tandoor configuration page are exposed under:

- `tandoor.config`

Sensitive values are exposed under:

- `tandoor.secrets`

## Install example

```bash
helm upgrade --install tandoor ./tandoor-helm \
	--set tandoor.secrets.secretKey='replace-me' \
	--set tandoor.secrets.postgresPassword='replace-me' \
	--set ingress.host='recipies.example.com' \
	--set ingress.tls.clusterIssuer='default'
```
