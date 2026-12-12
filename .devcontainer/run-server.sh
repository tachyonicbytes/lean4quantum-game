#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
engine_dir="$repo_root/vendor/leangame"
if [[ ! -d "$engine_dir/node_modules" ]]; then
  echo "Run bash scripts/setup-local-server.sh first." >&2
  exit 1
fi

# Build before serving so a failed migration cannot leave an empty game page.
make -C "$repo_root" build

echo 'Starting the game at http://localhost:3000/g/local/game'
cd "$engine_dir"
exec npm start
