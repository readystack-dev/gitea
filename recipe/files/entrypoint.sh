#!/usr/bin/env bash
# ReadyStack Gitea entrypoint: first-boot config (sqlite, INSTALL_LOCK) + migrate + admin.
set -e
DATA=/data
# app.ini lives on the data volume: its SECRET_KEY encrypts stored 2FA secrets and tokens, so a
# config regenerated on every container re-create (the old /etc/gitea path) silently broke them.
CONF=$DATA/gitea/conf/app.ini
mkdir -p "$DATA/gitea/conf"
if [ ! -f "$CONF" ]; then
  SK=$(gitea generate secret SECRET_KEY)
  IT=$(gitea generate secret INTERNAL_TOKEN)
  cat > "$CONF" <<INI
APP_NAME = ReadyStack Gitea
RUN_USER = gitea
RUN_MODE = prod
[server]
HTTP_PORT = 3000
ROOT_URL  = http://localhost:3000/
DISABLE_SSH = false
START_SSH_SERVER = true
SSH_PORT = 2222
SSH_LISTEN_PORT = 2222
[database]
DB_TYPE = sqlite3
PATH    = $DATA/gitea/gitea.db
[repository]
ROOT = $DATA/git/repositories
[security]
INSTALL_LOCK   = true
SECRET_KEY     = $SK
INTERNAL_TOKEN = $IT
[service]
DISABLE_REGISTRATION = true
INI
fi
export GITEA_WORK_DIR="$DATA"
# Git over SSH is Gitea's built-in server on 2222 (the container runs as the unprivileged gitea user, and
# the image carries no sshd). A config written by an earlier release enabled SSH on 22 with nothing
# listening; turn the built-in server on once, leaving any SSH setting the operator made alone.
if ! grep -q '^START_SSH_SERVER' "$CONF"; then
  GITEA__server__START_SSH_SERVER=true GITEA__server__SSH_PORT=2222 GITEA__server__SSH_LISTEN_PORT=2222 \
    gitea config edit-ini --config "$CONF" --apply-env --in-place
fi
# GITEA__<section>__<KEY> variables set app.ini values on every start, as upstream's image does (the shipped
# 1.27.3-r1 handbooks told customers to set ROOT_URL; with no --apply-env on a normal start the image ignored it).
if env | grep -q '^GITEA__'; then
  gitea config edit-ini --config "$CONF" --apply-env --in-place
fi
gitea migrate --config "$CONF"
# Create the admin on first boot. The password is GITEA_ADMIN_PASSWORD, or — when that is unset —
# a random one generated now and written ONLY to $DATA/gitea/initial_admin_password (mode 600).
# There is no built-in default password: a known one is a takeover of every unconfigured install.
if [ "$(gitea admin user list --config "$CONF" 2>/dev/null | tail -n +2 | grep -c .)" -eq 0 ]; then
  PW="${GITEA_ADMIN_PASSWORD:-}"
  MUST=false
  if [ -z "$PW" ]; then
    PW="$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 24)"
    MUST=true
    ( umask 077; printf '%s\n' "$PW" > "$DATA/gitea/initial_admin_password" )
    echo "gitea: GITEA_ADMIN_PASSWORD not set — generated the admin password into $DATA/gitea/initial_admin_password (read it, log in, change it)"
  fi
  gitea admin user create --username admin --password "$PW" \
    --email admin@readystack.dev --admin --must-change-password="$MUST" --config "$CONF"
  unset PW
fi
exec gitea web --config "$CONF"
