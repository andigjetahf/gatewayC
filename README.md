# gatewayC — Nginx Reverse Proxy & TLS (CT 147 — 192.168.200.47)

Pika e vetme e hyrjes së platformës (`klubet.harryfultz.local` dhe `storage.klubet.harryfultz.local`), ekzekutuar 100% në Docker.

## Konfigurimi & Ngritja

```bash
cp .env.example .env
# Prodhim: vendosni fullchain.pem dhe privkey.pem nga CA e brendshme e shkolles ne certs/
# Zhvillim: chmod +x scripts/generate-dev-cert.sh && ./scripts/generate-dev-cert.sh
docker compose up -d
docker compose exec nginx nginx -t
```

## Rutimi & Siguria

- `/` → `frontendC` (`192.168.200.40:3000`)
- `/api/v1/auth/*` → `authC` (`192.168.200.42:4001`)
- `/api/v1/core/*` → `backendC` (`192.168.200.41:4000`)
- `/api/v1/{academic-years,clubs,modules,materials,projects,submissions,uploads,files}/*` → `clubC` (`192.168.200.45:4003`)
- `storage.klubet.harryfultz.local` → `storageC` (`192.168.200.46:9000`, `Host` i ruajtur për SigV4, `proxy_buffering off`, `client_max_body_size 110m`, pa query params në access log)
- `/internal/*`, `/healthz`, `/readyz`, `/.well-known/jwks.json` → **bllokohen (`403`)**

## Dokumentacioni Qendror

- [docs/README.md](docs/README.md) — udhëzuesi i plotë i deploy-it (NTP, DNS, TLS, Proxmox Firewall, backup/restore).
- [docs/Readme.txt](docs/Readme.txt) — dokumenti master i arkitekturës, kontratave API, RBAC dhe ADR-ve (`ADR-001`–`ADR-018`).
