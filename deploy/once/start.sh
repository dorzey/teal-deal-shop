#!/usr/bin/env bash
# Runs the collector and Caddy; if either exits, stop both so the container restarts.
set -u
.venv/bin/python3 collector.py &
app=$!
caddy run --config deploy/once/Caddyfile --adapter caddyfile &
proxy=$!
# SIGTERM makes the collector flush and close cleanly
trap 'kill -TERM $app $proxy 2>/dev/null; wait; exit 0' TERM INT
wait -n
kill -TERM $app $proxy 2>/dev/null
wait
exit 1
