#!/usr/bin/env bash
# Search the whole repo, or list documents by tag from index.json.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
  printf 'usage: %s <text>          full-text search, prints path:line\n' "$0"
  printf '       %s --tag <tag>    list indexed docs with that tag\n' "$0"
}

case "${1:-}" in
  --tag|-t)
    tag="${2:-}"
    [ -n "$tag" ] || { usage; exit 2; }
    node -e '
      const idx = require(process.argv[1]);
      const hits = idx.documents.filter(d => d.tags.includes(process.argv[2]));
      if (!hits.length) process.exit(1);
      for (const d of hits) console.log(`${d.path}\t[${d.status}]\t${d.summary}`);
    ' "$ROOT/index.json" "$tag"
    ;;
  -h|--help|'')
    usage
    [ -n "${1:-}" ] || exit 2
    ;;
  *)
    grep -rniI \
      --exclude-dir=.git --exclude-dir=node_modules \
      --include='*.md' --include='*.json' --include='*.sh' --include='*.conf' --include='*.txt' \
      -e "$*" "$ROOT" | sed "s#$ROOT/##" | head -200
    ;;
esac
