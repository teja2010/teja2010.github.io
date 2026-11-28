#!/usr/bin/env bash
# Build the whole site: mdBook notes under /notes/, Hugo for everything else.
# Local builds and CI both run this script.
#
# Usage:
#   ./build.sh          build into public/
#   ./build.sh --run    build, then serve public/ at http://localhost:${PORT:-8000}
#
# Pinned tool versions (keep in sync with .github/workflows/deploy.yml):
#   mdBook 0.5.4, Hugo 0.170.1 (extended)
set -euo pipefail

run_server=false
for arg in "$@"; do
  case "$arg" in
    --run) run_server=true ;;
    *) echo "unknown argument: $arg" >&2; exit 2 ;;
  esac
done

cd "$(dirname "$0")"

rm -rf book public

mdbook build

hugo --minify --gc

mkdir -p public/notes
cp -r book/. public/notes/

if [ "$run_server" = true ]; then
  port="${PORT:-8000}"
  echo "Serving public/ at http://localhost:${port}/ (Ctrl+C to stop)"
  exec python3 -m http.server "$port" -d public
fi
