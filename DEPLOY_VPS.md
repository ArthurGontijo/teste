# VPS deployment checklist

## 1) Server prerequisites

- Docker Engine + Docker Compose plugin installed.
- DNS A records pointing to VPS public IP:
  - evolution.arthurgontijo.com.br
  - n8n.arthurgontijo.com.br
- Ports 80 and 443 open in firewall/security group.

## 2) Configure environment variables

From project root:

```bash
cp .env.example .env
```

Edit `.env` and replace all `change_me_*` values.

## 3) First TLS certificate issuance

From project root:

```bash
bash init_certs.sh
```

This starts nginx in challenge mode, creates certs with certbot, and reloads nginx.

## 4) Start all services

From project root:

```bash
bash start_services.sh
```

## 5) Stop all services

```bash
bash shutdown.sh
```

## Notes

- Databases are not exposed publicly.
- Certificates are persisted in `proxy/certs/letsencrypt`.
- ACME challenge webroot is persisted in `proxy/certs/www`.
- If domain names change, update both `.env` and `proxy/default.conf`.
