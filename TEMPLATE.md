# Homepage 2.8 Dashboard: Railway template spec

## Listing

| Field | Value |
|---|---|
| Name | **Homepage 2.8 Dashboard** |
| Description | Self-hosted start page for your apps and bookmarks, behind a password. (70 chars) |
| Category | Other |
| Icon | `https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/homepage.png` |
| Repo | `baranberkay96/homepage-railway` (source of the start command; the service runs the official image) |

## Base market templates (checked 2026-11-30)

| Code | Deploys | Stack | Problems |
|---|---|---|---|
| `homepage` | 7 | third-party repo build | unpinned, no auth, no volume check |
| `homepage-template` | 2 | third-party repo build | unpinned, no auth |
| `homepage-2` | 1 | `ghcr.io/gethomepage/homepage:latest` | floating tag, dashboard open to the internet |

## Improvements over market templates

1. Homepage's own password gate (v2.0+) is **forced on**; an empty/short/overlong password locks it with a random one and logs the fix (STANDARD 8.29/8.40).
2. Generated password and session secret; secure cookies via `HOMEPAGE_EXTERNAL_URL=https://{domain}`.
3. Host check limited to the Railway domain (+ `healthcheck.railway.app`, needed for Railway's probe) instead of `*`.
4. Pinned image digest (v2.8.0), volume at `/app/config`, healthcheck `/api/healthcheck`, logs to stdout only.

## Pinned versions

| Service | Source | Version | Checked |
|---|---|---|---|
| Homepage | `ghcr.io/gethomepage/homepage:v2.8.0@sha256:019d8f06…1b18` | v2.8.0 (2026-11-11, latest) | 2026-11-30 |

## Services

### Homepage
- Official image; start command from `services/homepage/homepage-start.sh` (joined by `services/to-template.py`), ending with the image's `docker-entrypoint.sh node server.js`.
- Public domain, `targetPort` 3000, `PORT=3000`, healthcheck `/api/healthcheck` (public by design), 300 s, restart `ON_FAILURE` ×10, volume `/app/config`.

## Resource estimate

Measured on the test deploy (2026-11-30): idle 170-190 MiB RAM, ~0.03 vCPU.

| Service | Idle RAM | Typical RAM | CPU |
|---|---|---|---|
| Homepage | 180 MB | 200-300 MB (more widgets → more polling) | 0.03 idle |

Estimated cost: ≈ $2-3/month. Minimum plan: Trial/Free (fits 0.5 GB).

## Verification checklist

- [x] Service SUCCESS; `/api/healthcheck` 200.
- [x] Anonymous `/` → 307 to sign-in; anonymous `/api/services` → 307.
- [x] Wrong password → 401; generated password → signed in, dashboard 200 (example config written to the volume).
- [x] `HOMEPAGE_AUTH_PASSWORD=abc` (8.29): deploy SUCCESS, "LOCKED" warning logged, `abc` rejected (401).
- [ ] Post-publish deploy: not run (publishing blocked by the workspace live-template limit).

## Open questions

- Homepage does not rate-limit password attempts (upstream note). The generated password is 32 random alphanumerics; users who choose their own are warned in the README.
- Editing YAML needs `railway ssh` (no web editor upstream).
