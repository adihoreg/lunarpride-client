#!/usr/bin/env bash
set -euo pipefail

ROOT="/workspaces/lunarpride-client"
cd "$ROOT"

if [[ ! -s "$ROOT/site/index.html" ]]; then
  echo "Lunarpride runtime belum tersedia: site/index.html tidak ditemukan."
  echo "Folder site/ adalah hasil build pribadi dan tidak diunduh dari GitHub."
  exit 0
fi

if curl -fsS --max-time 2 http://127.0.0.1:8262/ >/dev/null 2>&1; then
  echo "Lunarpride runtime sudah aktif di port 8262."
  exit 0
fi

nohup python3 scripts/serve_minecraft_web.py \
  --web "$ROOT/site" \
  --bind 0.0.0.0 \
  --port 8262 \
  --quiet \
  --coop-coep credentialless \
  >/tmp/lunarpride-runtime.log 2>&1 </dev/null &

for _ in $(seq 1 40); do
  if curl -fsS --max-time 2 http://127.0.0.1:8262/ >/dev/null 2>&1; then
    echo "Lunarpride runtime aktif di port 8262 (Codespaces private forwarding)."
    exit 0
  fi
  sleep 1
done

echo "Lunarpride runtime gagal dimulai. Log: /tmp/lunarpride-runtime.log" >&2
tail -n 40 /tmp/lunarpride-runtime.log >&2 || true
exit 1
