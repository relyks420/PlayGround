#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
DEPLOYMENT_OUTPUT="/home/runner/work/_temp/omgithub-web/deployment-output.json"
BUILT_DIR="$PROJECT_DIR/dist"

run_timed() {
  /usr/bin/time -p "$@"
}

[[ "$PORT" =~ ^[0-9]+$ ]] || { echo 'PORT must be a valid port number.' >&2; exit 1; }
run_timed npm install --no-audit --no-fund
run_timed npm run build
run_timed mkdir -p "$(dirname "$DEPLOYMENT_OUTPUT")"
run_timed node -e 'const fs=require("node:fs"); const path=require("node:path"); const project=process.argv[1]; const directory=path.join(project,"dist"); fs.writeFileSync(process.argv[2], JSON.stringify({project,directory}));' "$PROJECT_DIR" "$DEPLOYMENT_OUTPUT"

exec /usr/bin/time -p "$PROJECT_DIR/node_modules/.bin/serve" -l "$PORT" "$BUILT_DIR"
