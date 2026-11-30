# Homepage start (Railway). Runs before the image's own entrypoint.
# Homepage's password gate is forced on; no deploy-form value stops the deploy.
log() { echo "[homepage-start] $*"; }
rnd() { head -c 48 /dev/urandom | base64 | tr -dc A-Za-z0-9 | head -c 40; }
case "${PORT:-}" in
"" | *[!0-9]*) log "PORT=${PORT:-} is not a number, using 3000"; export PORT=3000 ;;
esac
export HOMEPAGE_AUTH_ENABLED=true
P="${HOMEPAGE_AUTH_PASSWORD:-}"
if [ -z "${HOMEPAGE_OIDC_ISSUER:-}" ] && { [ ${#P} -lt 12 ] || [ ${#P} -gt 128 ]; }; then
log "WARNING: HOMEPAGE_AUTH_PASSWORD must be 12-128 characters (got ${#P})."
log "The dashboard is LOCKED with a random password nobody knows."
log "Fix: set HOMEPAGE_AUTH_PASSWORD (12-128 characters) on this service and redeploy."
export HOMEPAGE_AUTH_PASSWORD="$(rnd)"
fi
unset P
S="${HOMEPAGE_AUTH_SECRET:-}"
if [ ${#S} -lt 32 ]; then
log "WARNING: HOMEPAGE_AUTH_SECRET is shorter than 32 characters; using a random one (sessions end on every restart)."
export HOMEPAGE_AUTH_SECRET="$(rnd)"
fi
unset S
D="${RAILWAY_PUBLIC_DOMAIN:-}"
if [ -z "${HOMEPAGE_EXTERNAL_URL:-}" ] && [ -n "$D" ]; then
export HOMEPAGE_EXTERNAL_URL="https://$D"
fi
H="${HOMEPAGE_ALLOWED_HOSTS:-}"
for X in "$D" healthcheck.railway.app; do
if [ -n "$X" ]; then
case ",$H," in
*",$X,"*) ;;
*) H="${H:+$H,}$X" ;;
esac
fi
done
export HOMEPAGE_ALLOWED_HOSTS="$H"
mkdir -p /app/config
log "password gate on; external URL ${HOMEPAGE_EXTERNAL_URL:-unset}; allowed hosts $HOMEPAGE_ALLOWED_HOSTS; port $PORT"
exec /usr/local/bin/docker-entrypoint.sh node server.js
