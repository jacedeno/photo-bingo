#!/usr/bin/env bash
# Deploy the Worker. Uses CLOUDFLARE_API_TOKEN / CLOUDFLARE_ACCOUNT_ID from the environment,
# or a file with CF_API_TOKEN and ACCOUNT_ID (CF_ENV_FILE, kept outside this repo).
set -euo pipefail
cd "$(dirname "$0")"
if [ -z "${CLOUDFLARE_API_TOKEN:-}" ]; then
  set -a; . "${CF_ENV_FILE:-$HOME/.secrets/cloudflare-geekforge.env}"; set +a
  export CLOUDFLARE_API_TOKEN="$CF_API_TOKEN" CLOUDFLARE_ACCOUNT_ID="$ACCOUNT_ID"
fi
trap 'rm -rf .wrangler' EXIT
npx -y wrangler@4 deploy "$@"
