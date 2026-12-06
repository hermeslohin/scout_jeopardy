#!/bin/sh
# Build and (re)start Scout Jeopardy in a Docker container.
#
#   ./deploy.sh [PUBLIC_URL] [PORT]
#
#   PUBLIC_URL  address players type / scan, e.g. https://jeopardy.example.org
#               (default: http://<this computer's LAN address>:<PORT>)
#   PORT        port on this computer (default 8649)
#
# Optional settings file ./jeopardy.env (copy jeopardy.env.example) can set
# PUBLIC_URL, PORT, NAME, UNIT, TEAMS and HOST_KEY_FILE. Command-line
# arguments win over the file.
#
# The host key (the password for the game board) is read from HOST_KEY_FILE.
# If that file does not exist, a random key is created there (readable only by
# you). It is passed to the container through the environment, never on the
# command line, and never printed.
#
# Editing questions.txt or images/ does NOT need a deploy: click "New game".
set -e
cd "$(dirname "$0")"
APP_DIR="$PWD"
[ -f ./jeopardy.env ] && . ./jeopardy.env
[ -n "$1" ] && PUBLIC_URL="$1"
[ -n "$2" ] && PORT="$2"
PORT="${PORT:-8649}"
NAME="${NAME:-scout-jeopardy}"
HOST_KEY_FILE="${HOST_KEY_FILE:-$HOME/.config/scout_jeopardy/host-key.txt}"
if [ -z "$PUBLIC_URL" ]; then
  LAN_IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
  PUBLIC_URL="http://${LAN_IP:-127.0.0.1}:$PORT"
fi
if [ ! -s "$HOST_KEY_FILE" ]; then
  mkdir -p "$(dirname "$HOST_KEY_FILE")"
  ( umask 077; python3 -c "import secrets;print(secrets.token_urlsafe(12))" > "$HOST_KEY_FILE" )
  echo "Created a new host key in $HOST_KEY_FILE (open that file to see it)."
fi
chmod 600 "$HOST_KEY_FILE"

docker build -q --pull -f Containerfile -t "$NAME:latest" . >/dev/null
docker rm -f "$NAME" >/dev/null 2>&1 || true
set -- -e HOST_KEY -e PUBLIC_URL
[ -n "$UNIT" ] && set -- "$@" -e UNIT
[ -n "$TEAMS" ] && set -- "$@" -e TEAMS
[ -n "$ANSWER_SECS" ] && set -- "$@" -e ANSWER_SECS
[ -n "$DD_SECS" ] && set -- "$@" -e DD_SECS
[ -n "$TIE_SECS" ] && set -- "$@" -e TIE_SECS
[ -n "$WRITE_SECS" ] && set -- "$@" -e WRITE_SECS
[ -n "$FINAL_SECS" ] && set -- "$@" -e FINAL_SECS
export PUBLIC_URL UNIT TEAMS ANSWER_SECS DD_SECS TIE_SECS WRITE_SECS FINAL_SECS
HOST_KEY="$(head -n1 "$HOST_KEY_FILE")" docker run -d --name "$NAME" --restart unless-stopped \
  "$@" \
  --read-only --tmpfs /tmp:rw,noexec,nosuid,size=16m \
  --cap-drop ALL --security-opt no-new-privileges \
  --memory 256m --pids-limit 200 --ulimit nofile=1024:1024 \
  -p "$PORT:8649" \
  -v "$APP_DIR:/data:ro" \
  "$NAME:latest" >/dev/null
sleep 2
docker ps --filter "name=^$NAME\$" --format '{{.Names}}  {{.Status}}  {{.Ports}}'
echo "Board:   $PUBLIC_URL/"
echo "Phones:  $PUBLIC_URL/buzz"
curl -fsS "http://127.0.0.1:$PORT/healthz" && echo
