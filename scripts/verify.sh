#!/usr/bin/env bash
# Check that the live machine matches state/stack.json and that every documented
# entry point still works. Read-only: makes no changes.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STATE="$ROOT/state/stack.json"
CFG="$HOME/.config/opencode"
get() { node "$ROOT/scripts/lib/get.mjs" "$STATE" "$@"; }
pass=0
fail=0
ok() { printf 'PASS  %s\n' "$1"; pass=$((pass + 1)); }
bad() { printf 'FAIL  %s\n' "$1"; fail=$((fail + 1)); }
has() { command -v "$1" >/dev/null 2>&1; }

# --- state files and index -------------------------------------------------
if node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$STATE" 2>/dev/null; then ok 'state/stack.json parses'; else bad 'state/stack.json parses'; fi
if node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$ROOT/state/skills.json" 2>/dev/null; then ok 'state/skills.json parses'; else bad 'state/skills.json parses'; fi
if node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$ROOT/index.json" 2>/dev/null; then ok 'index.json parses'; else bad 'index.json parses'; fi

count="$(node -e 'console.log(require(process.argv[1]).skills.length)' "$ROOT/state/skills.json" 2>/dev/null || echo 0)"
[ "$count" = "$(get counts.totalSkills)" ] && ok "skills.json lists $count skills" || bad "skills.json lists $count, expected $(get counts.totalSkills)"

missing_frontmatter=0
while IFS= read -r doc; do
  [ -f "$ROOT/$doc" ] && [ "$(head -1 "$ROOT/$doc")" = '---' ] || missing_frontmatter=$((missing_frontmatter + 1))
done < <(node -e 'require(process.argv[1]).documents.forEach(d=>console.log(d.path))' "$ROOT/index.json" 2>/dev/null)
[ "$missing_frontmatter" = 0 ] && ok 'every indexed doc has frontmatter' || bad "$missing_frontmatter indexed docs lack frontmatter"

# --- runtimes --------------------------------------------------------------
PY_MINOR="$(get versions.python | cut -d. -f1,2)"
python3 --version 2>/dev/null | grep -q "$PY_MINOR" && ok "Python $PY_MINOR" || bad "Python $PY_MINOR"
node -v 2>/dev/null | grep -q "$(get versions.node | cut -d. -f1)" && ok "Node $(get versions.node | cut -d. -f1)" || bad "Node $(get versions.node | cut -d. -f1)"
has opencode && ok 'opencode CLI present' || bad 'opencode CLI present'
has mise && ok 'mise present' || bad 'mise present'

# --- skills ----------------------------------------------------------------
SKILLS="$(get paths.skills)"
design_count=0
for id in hallmark impeccable frontend-design better-interface better-accessibility better-colors better-layout better-motion better-typography better-ui better-writing interface-review state-machine break design-toolkit; do
  [ -f "$SKILLS/$id/SKILL.md" ] && design_count=$((design_count + 1)) || printf '       missing skill: %s\n' "$id"
done
[ "$design_count" = "$(get counts.designSkills)" ] && ok "$design_count design skills installed" || bad "$design_count design skills, expected $(get counts.designSkills)"
grep -q "$(get sources.ponytail.package)" "$CFG/opencode.json" 2>/dev/null && ok 'Ponytail plugin in global config' || bad 'Ponytail plugin in global config'
grep -rq 'impeccable' "$SKILLS/impeccable/SKILL.md" 2>/dev/null && ! grep -rq '\.opencode/skills/impeccable' "$SKILLS/impeccable" 2>/dev/null && ok 'impeccable paths patched' || bad 'impeccable paths patched'
[ "$("$SKILLS/impeccable/scripts/impeccable" --version 2>/dev/null)" = "$(get versions.impeccable)" ] && ok "impeccable $(get versions.impeccable)" || bad "impeccable $(get versions.impeccable)"

# --- MCP -------------------------------------------------------------------
for server in chrome-devtools shadcn; do
  grep -q "\"$server\"" "$CFG/opencode.json" 2>/dev/null && ok "config has $server" || bad "config has $server"
done
if node -e 'const c=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8")); process.exit(c.mcp.servers["chrome-devtools"].environment.FONTCONFIG_FILE===process.argv[2]?0:1)' "$CFG/opencode.json" "$(get paths.fontconfig)" 2>/dev/null; then ok 'chrome-devtools passes FONTCONFIG_FILE'; else bad 'chrome-devtools passes FONTCONFIG_FILE'; fi
if has opencode; then
  mcp="$(opencode mcp list 2>/dev/null || true)"
  echo "$mcp" | grep -q '✓ chrome-devtools' && ok 'chrome-devtools connected' || bad 'chrome-devtools connected'
  echo "$mcp" | grep -q '✓ shadcn' && ok 'shadcn connected' || bad 'shadcn connected'
fi

# --- browser and catalog ---------------------------------------------------
CHROME="$(get paths.chrome)"
[ -x "$CHROME" ] && ok 'Chrome binary present' || bad 'Chrome binary present'
MISSING="$(LD_LIBRARY_PATH="$(get paths.chromeDeps)" ldd "$CHROME" 2>/dev/null | grep 'not found' || true)"
[ -z "$MISSING" ] && ok 'Chrome shared libraries resolve' || bad "Chrome missing libs: $MISSING"
[ -f "$(get paths.fontconfig)" ] && ok 'fontconfig file present' || bad 'fontconfig file present'
[ -x "$(get paths.renderWrapper)" ] && ok 'Hallmark render wrapper executable' || bad 'Hallmark render wrapper executable'
CAT="$(get paths.catalog)"
python3 "$CAT/scripts/search.py" 'brutalist editorial' --domain style 2>/dev/null | grep -q 'Style ID' && ok 'design-toolkit catalog search works' || bad 'design-toolkit catalog search works'
[ -f "$CAT/LICENSE" ] && ok 'catalog LICENSE present' || bad 'catalog LICENSE present'

# --- security --------------------------------------------------------------
if grep -rIqE 'ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}' "$ROOT" 2>/dev/null; then bad 'no secrets in repo'; else ok 'no secrets in repo'; fi
if git -C "$ROOT" remote -v 2>/dev/null | grep -qE 'https?://[^/@]*:[^@]*@'; then bad 'git remote has no inline credentials'; else ok 'git remote has no inline credentials'; fi

printf '\n%d passed, %d failed\n' "$pass" "$fail"
[ "$fail" = 0 ]
