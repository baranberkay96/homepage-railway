# NOTICE: Homepage template

## Software deployed

| Component | Licence | Source |
|---|---|---|
| Homepage 2.8.0 | GPL-3.0 (© the Homepage contributors) | https://github.com/gethomepage/homepage, official image `ghcr.io/gethomepage/homepage:v2.8.0`, used unmodified |

## Written for this template

- `services/homepage/homepage-start.sh`, `services/to-template.py` (adapted from our own Mongo Express template), `template.json`, `README.md`, `TEMPLATE.md`, this file. MIT, © 2026 the template author.
- Nothing is built. template.json carries `homepage-start.sh` as the start command; it ends by running the image's own `docker-entrypoint.sh node server.js`.

## Upstream sources checked (2026-11-30, read only; nothing was executed locally)

- `gethomepage/homepage` v2.8.0: `Dockerfile`, `docker-entrypoint.sh` (IPv6 bind with IPv4 fallback, `/app/config`), `src/proxy.js` and `src/utils/auth.js` (host check before every route, `/api/healthcheck` public), `src/utils/env.js` (`HOMEPAGE_AUTH_ENABLED`), `docs/installation/index.md` (password and OIDC gate, `HOMEPAGE_ALLOWED_HOSTS`).
- GHCR index digest of the image.

## Market templates reviewed

`homepage-2`, `homepage-template`, `homepage` (Railway marketplace): read for topology only. Nothing was copied.

## Names and affiliation

Community template, not affiliated with or endorsed by the Homepage project. Icon from homarr-labs/dashboard-icons (Apache-2.0).
