#!/usr/bin/env bash
set -euo pipefail
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$repo_root"

case "${#}:${1:-}" in
  1:claims-check) ;;
  *)
    echo "usage: agent-check.sh claims-check" >&2
    exit 64
    ;;
esac

if ! command -v python3 >/dev/null 2>&1; then
  echo "agent-check.sh: missing required command: python3" >&2
  exit 127
fi

python3 scripts/backfill_publish_dates.py --check
python3 scripts/generate_claims.py --check
