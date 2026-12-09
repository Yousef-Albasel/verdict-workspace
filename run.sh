#!/usr/bin/env bash
# Start Verdict's three local services. Run from any directory with Git Bash/WSL.
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
AI="$ROOT/Verdict AI"
BACKEND="$ROOT/Verdict Backend"
FRONTEND="$ROOT/Verdict Frontend/verdict-frontend"

fail() { printf 'Verdict: %s\n' "$*" >&2; exit 1; }
command -v bun >/dev/null 2>&1 || fail "Bun is missing. Install Bun and reopen your terminal."
command -v curl >/dev/null 2>&1 || fail "curl is missing."

if [[ -x "$AI/.venv-win/Scripts/python.exe" ]]; then
  PYTHON="$AI/.venv-win/Scripts/python.exe"
elif [[ -x "$AI/.venv/bin/python" ]]; then
  PYTHON="$AI/.venv/bin/python"
else
  fail "Create a Python environment in 'Verdict AI/.venv-win' (Windows) or '.venv' (Linux/macOS), then install requirements.txt."
fi

[[ -f "$AI/.env" && -f "$BACKEND/.env" ]] || fail "Add .env files to Verdict AI and Verdict Backend. See their .env.example files."
[[ -d "$BACKEND/node_modules" && -d "$FRONTEND/node_modules" ]] || fail "Run 'bun install' in Verdict Backend and Verdict Frontend/verdict-frontend first."
"$PYTHON" -c 'import uvicorn, dotenv' >/dev/null 2>&1 || fail "AI Python dependencies are missing. Install Verdict AI/requirements.txt in its environment."

port_busy() {
  "$PYTHON" - "$1" <<'PY'
import socket, sys
with socket.socket() as sock:
    sock.settimeout(0.5)
    sys.exit(sock.connect_ex(("127.0.0.1", int(sys.argv[1]))) == 0)
PY
}

if [[ "${1:-}" == "--check" ]]; then
  for port in 8000 3001 3000; do
    if port_busy "$port"; then printf 'Port %s: available\n' "$port";
    else printf 'Port %s: already in use\n' "$port"; fi
  done
  printf 'Verdict dependencies and environment files are present.\n'
  (cd "$BACKEND" && bun scripts/check-db.ts) || fail "Database check failed. See the diagnostic above."
  exit 0
fi
[[ $# -eq 0 ]] || fail "Usage: ./run.sh [--check]"

for port in 8000 3001 3000; do
  port_busy "$port" || fail "Port $port is already in use. Stop the existing service before starting Verdict."
done

pids=()
cleanup() {
  trap - EXIT INT TERM
  if ((${#pids[@]})); then
    printf '\nStopping Verdict services...\n'
    for pid in "${pids[@]}"; do
      if [[ "$OSTYPE" == msys* && -x /c/Windows/System32/taskkill.exe ]]; then
        winpid="$(ps -W | awk -v target="$pid" '$1 == target { print $4; exit }')"
        if [[ "$winpid" =~ ^[0-9]+$ ]]; then
          /c/Windows/System32/taskkill.exe /PID "$winpid" /T /F >/dev/null 2>&1 || true
        fi
      fi
      kill "$pid" 2>/dev/null || true
    done
    for pid in "${pids[@]}"; do wait "$pid" 2>/dev/null || true; done
  fi
}
trap cleanup EXIT
trap 'cleanup; exit 130' INT
trap 'cleanup; exit 143' TERM

wait_ready() {
  local endpoint="$1" ready=0 attempt pid
  for ((attempt=0; attempt<60; attempt++)); do
    if curl --silent --fail --max-time 2 --output /dev/null "$endpoint"; then ready=1; break; fi
    for pid in "${pids[@]}"; do kill -0 "$pid" 2>/dev/null || fail "A service stopped during startup. Check the output above."; done
    sleep 1
  done
  ((ready)) || fail "Timed out waiting for $endpoint. Check the output above."
}

printf 'Starting AI on :8000 and backend on :3001...\n'
(cd "$AI" && exec "$PYTHON" -m uvicorn src.server:app --host 127.0.0.1 --port 8000) & pids+=("$!")
(cd "$BACKEND" && exec bun index.ts) & pids+=("$!")
wait_ready 'http://127.0.0.1:8000/health'
wait_ready 'http://127.0.0.1:3001/health'
(cd "$BACKEND" && bun scripts/check-db.ts) || fail "Database check failed. See the diagnostic above."

# The browser requests /api/config immediately. Do not expose the frontend until
# its backend is listening and the database has passed a real connection check.
printf 'Backend ready. Starting frontend on :3000...\n'
(cd "$FRONTEND" && exec bun node_modules/next/dist/bin/next dev --hostname 127.0.0.1 --port 3000) & pids+=("$!")
wait_ready 'http://127.0.0.1:3000/'

printf '\nVerdict is ready: http://127.0.0.1:3000/\nPress Ctrl+C to stop all three services.\n'
wait -n "${pids[@]}" || fail "A Verdict service stopped unexpectedly."
fail "A Verdict service stopped unexpectedly."
