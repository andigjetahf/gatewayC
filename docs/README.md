# Dokumentacioni Qendror i Platformës (`gatewayC/docs/`)

Platforma përdor saktësisht **10 repository Git** (`1 repo = 1 Proxmox LXC`). Dokumentacioni master i arkitekturës, ADR-ve dhe udhëzuesi i deployment-it ruhen në rrënjën lokale (`Readme.txt`) dhe versionohen në GitHub brenda **`gatewayC/docs/`**.

## Harta e 10 Kontejnerëve Proxmox LXC (`192.168.200.0/24`)

| Repo në rrënjë | Proxmox CT | IP | Shërbimi | Portat |
|---|---|---|---|---|
| `dbC/` | CT 144 | `192.168.200.44` | PostgreSQL 16 + `init/` + `migrations/` + `seeds/` + `run-migrations.sh` | `5432/tcp` |
| `storageC/` | CT 146 | `192.168.200.46` | MinIO S3 + `init/init-minio.sh` (Versioning ON) | `9000/tcp`, `9001/tcp` |
| `queueC/` | CT 148 | `192.168.200.48` | Redis 7 (`redis.conf`, AOF, `noeviction`, `requirepass`) | `6379/tcp` |
| `gatewayC/` | CT 147 | `192.168.200.47` | Nginx Reverse Proxy + TLS (`nginx/`, `certs/`, `scripts/`, `docs/`) | `80/tcp`, `443/tcp` |
| `backupC/` | CT 149 | `192.168.200.49` | Cron + `pg_dump` + `mc mirror` + manifest versionesh + GFS `7d/4w/12m` | *Pa portë inbound* |
| `authC/` | CT 142 | `192.168.200.42` | Autentikim AD (LDAPS/LDAP) + JWT/JWKS + Redis DB 2 | `4001/tcp` |
| `routeC/` | CT 143 | `192.168.200.43` | Policy & RBAC PDP (internal-only) + Redis DB 1 | `4002/tcp` |
| `backendC/` | CT 129 | `192.168.200.41` | Core API, settings, njoftime (+SMTP plug-and-play), raporte, audit, backups | `4000/tcp` |
| `clubC/` | CT 145 | `192.168.200.45` | Klube, materiale, projekte, dorëzime, Presigned MinIO, BullMQ worker | `4003/tcp` |
| `frontendC/` | CT 128 | `192.168.200.40` | Next.js 15 App Router + Tailwind CSS v4 (standalone) | `3000/tcp` |

## Skedarët e Dokumentacionit në `gatewayC/docs/`

- `Readme.txt` — kopja e sinkronizuar e dokumentit master të arkitekturës dhe ADR-ve (`ADR-001`–`ADR-018`).
- `README.md` — ky udhëzues operativ për NTP, DNS, TLS, Proxmox Firewall dhe deployment.

> **Kujdes**: Mos vendosni kurrë skedarë `.env` realë, çelësa privatë TLS/JWT apo arkiva backup-i në Git. Çdo repo ka skedarin e vet `.env.example` dhe `.gitignore`.

---

## Parakushtet Kritike të Sistemit (Para Deploy-it)

1. **Sinkronizimi NTP (`ADR-017`)**: Konfiguroni të njëjtin server NTP (p.sh. Active Directory DC) në **të gjithë CT-të (`192.168.200.40–.49`)**. Drift-i i orës prish JWT (`iat`/`nbf`/`exp`), LDAPS dhe firmën AWS Signature V4 të MinIO-s. Verifikoni me `timedatectl status`.
2. **DNS i brendshëm**:
   - `klubet.harryfultz.local` → `192.168.200.47`
   - `storage.klubet.harryfultz.local` → `192.168.200.47`
3. **Proxmox Firewall (i detyrueshëm)**: Docker modifikon `iptables` dhe **anashkalon UFW**. Zbatoni allowlist-in e Seksionit 10 të `Readme.txt` në Proxmox Firewall në nivel datacenter/CT.
4. **TLS / Certifikata (`gatewayC/certs/`)**: Vendosni `fullchain.pem` dhe `privkey.pem` nga CA e brendshme e shkollës (SAN: `klubet.harryfultz.local`, `storage.klubet.harryfultz.local`), ose për testim ekzekutoni `gatewayC/scripts/generate-dev-cert.sh` dhe instaloni `ca.crt` si *Trusted Root*.
5. **Lejet e skripteve**: Sigurohuni që skriptet `.sh` kanë `chmod +x` dhe fund rreshti **LF**.

---

## Rradha e Ngritjes & Verifikimit

Shih **Seksionin 14** të `docs/Readme.txt`:
`dbC` → `dbC/run-migrations.sh` → `storageC` → `queueC` → `gatewayC` (`nginx -t`) → `authC` (`./scripts/generate-keys.sh ed25519`) → `routeC` → `backendC` → `clubC` → `frontendC` → `backupC`.

## Shënim për MinIO Versioning & Backup

- `mc mirror --preserve --overwrite` sinkronizon vetëm gjendjen aktuale të objekteve; `backupC` ruan edhe `versions-manifest.jsonl` (`mc ls --recursive --versions --json`).
- Për replikim të vazhdueshëm të **të gjitha versioneve historike S3**, konfiguroni `mc replicate` drejt një serveri/NAS dytësor MinIO në prodhim.

## Deshifrimi & Testimi i një Backup-i (`backupC/`)

```bash
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 \
  -pass env:BACKUP_ENCRYPTION_KEY \
  -in <skedari.enc> -out <skedari_i_deshifruar>
```

Testoni rregullisht nga `backupC/`: `docker compose exec backup /usr/local/bin/restore-check.sh`.
