# Deploy and Host Homepage with Railway

Homepage is a fast, fully static-feeling start page for your self-hosted services, bookmarks and status widgets, configured with simple YAML files. This template runs Homepage 2.8 on Railway with its password sign-in switched on, a generated password and a persistent volume for your configuration.

## About Hosting Homepage

Homepage is a Next.js app that reads `services.yaml`, `bookmarks.yaml`, `widgets.yaml` and `settings.yaml` from its config folder and renders a dashboard with live widgets (Docker, Sonarr, Proxmox, weather, search and 100+ others). It keeps no database: the YAML files are the state. Upstream recommends never exposing it without authentication, because widgets proxy requests to your services. This template keeps the config folder on a Railway volume, forces Homepage's built-in password gate on (it can never start open), allows only your Railway domain in its host check, and answers Railway's healthcheck on `/api/healthcheck`.

## Common Use Cases

- A personal or team start page with links to every self-hosted app you run
- A status board with service widgets, search and weather in one place
- A shared bookmark page for a small team, protected by one password
- A browser home page that follows you to every device

## Dependencies for Homepage Hosting

- One Railway service running the official `ghcr.io/gethomepage/homepage` image (pinned to v2.8.0 by digest)
- One Railway volume at `/app/config` for the YAML configuration

### Deployment Dependencies

- Homepage documentation: https://gethomepage.dev
- Source code: https://github.com/gethomepage/homepage
- Configuration reference: https://gethomepage.dev/configs/

### Implementation Details

| Service | Image | Purpose |
|---|---|---|
| Homepage | `ghcr.io/gethomepage/homepage:v2.8.0` | Dashboard web app, password gate, config on volume `/app/config` |

**First sign-in**

1. Open the service's public domain.
2. Copy the password from the `HOMEPAGE_AUTH_PASSWORD` variable on the Homepage service and sign in.
3. Homepage writes example YAML files to `/app/config` on first start. Edit them to add your apps (see below).

**Editing the configuration.** The YAML files live on the volume. Easiest ways to change them: use `railway ssh` into the service and edit `/app/config/*.yaml` with `vi`, or keep the files in your own repo and copy them in. Homepage picks up changes on the next page load. Values like `{{HOMEPAGE_VAR_NAME}}` in the YAML files are read from service variables with that name, so API keys for widgets can stay in Railway variables.

**Security.** The password gate is always on. An empty, shorter-than-12 or longer-than-128-character password locks the dashboard with a random password and the deploy log explains how to fix it. Optional OIDC sign-in: set `HOMEPAGE_OIDC_ISSUER`, `HOMEPAGE_OIDC_CLIENT_ID` and `HOMEPAGE_OIDC_CLIENT_SECRET`. Homepage has no built-in rate limit on password attempts; keep the generated 32-character password. For a custom domain, add it to `HOMEPAGE_ALLOWED_HOSTS` (comma-separated).

**Scaling.** One instance is enough; Homepage keeps its state in files, so do not add replicas.

**Upgrading.** The image is pinned to `v2.8.0` by digest. To upgrade, change the service's image to a newer tag from https://github.com/gethomepage/homepage/releases and redeploy; the volume keeps your configuration.

### Why Deploy Homepage on Railway?

Railway runs the dashboard with HTTPS, a persistent volume and a generated password in one click, so you get a private start page reachable from anywhere without running a server yourself. This is a community template and is not affiliated with the Homepage project.
