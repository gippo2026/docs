#!/usr/bin/env bash
# Idempotent installer for the documented OpenCode design + Ponytail setup.
# Re-run to repair a machine. Never writes credentials.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STATE="$ROOT/state/stack.json"
CFG="$HOME/.config/opencode"
SRC="${SETUP_SRC:-/tmp/opencode/src}"
BROWSERS="$HOME/.local/share/browsers"
DEPS="$HOME/.local/share/chrome-deps"
FONTS_ROOT="$HOME/.local/share/fonts-root"
FONT_DIR="$HOME/.local/share/fontconfig"
BIN_DIR="$HOME/.local/bin"
APT_BASE="$SRC/apt"
DEB_DIR="$SRC/debs"

get() { node "$ROOT/scripts/lib/get.mjs" "$STATE" "$@"; }
log() { printf '\n[setup] %s\n' "$*"; }
die() { printf '[setup] ERROR: %s\n' "$*" >&2; exit 1; }

for bin in node npm npx git mise opencode apt-get dpkg-deb; do
  command -v "$bin" >/dev/null 2>&1 || die "missing prerequisite: $bin"
done
mkdir -p "$CFG" "$SRC" "$BIN_DIR" "$FONT_DIR" "$(dirname "$(get paths.cd4Log)")"

# 1. Language and global packages.
PY_MINOR="$(get versions.python | cut -d. -f1,2)"
if ! python3 --version 2>/dev/null | grep -q "$PY_MINOR"; then
  log "installing Python $PY_MINOR via mise"
  mise use -g "python@$PY_MINOR"
fi
if ! npm ls -g puppeteer-core --depth=0 >/dev/null 2>&1; then
  log "installing puppeteer-core globally"
  npm i -g puppeteer-core
fi

# 2. Ponytail global plugin (official npm distribution of the GitHub repo).
if ! grep -q '@dietrichgebert/ponytail' "$CFG/opencode.json" 2>/dev/null; then
  log "installing the Ponytail plugin"
  opencode plugin add "$(get sources.ponytail.package)"
fi

# 3. Upstream sources. Only clone what is missing; keep user files in staging intact.
clone() {
  local id="$1" url="$2" ref="${3:-}"
  [ -d "$SRC/$id/.git" ] && return
  log "cloning $id"
  if [ -n "$ref" ]; then git clone --depth 1 --branch "$ref" "$url" "$SRC/$id";
  else git clone --depth 1 "$url" "$SRC/$id"; fi
}
clone hallmark "$(get sources.hallmark.url)"
clone impeccable "$(get sources.impeccable.url)" "$(get sources.impeccable.ref)"
clone krehel "$(get sources.krehel.url)"
clone uipro "$(get sources.ui-ux-pro-max-data.url)"
if [ ! -d "$SRC/anthropic/skills/frontend-design" ]; then
  log "cloning frontend-design (sparse)"
  git clone --depth 1 --filter=blob:none --sparse "$(get sources.frontend-design.url)" "$SRC/anthropic"
  git -C "$SRC/anthropic" sparse-checkout set skills/frontend-design
fi

# 4. Chrome for Testing. Discover the installed binary instead of pinning a patch version.
CHROME_BIN="$(find "$BROWSERS/chrome" -type f -path '*/chrome-linux64/chrome' 2>/dev/null | sort -V | tail -1 || true)"
if [ -z "$CHROME_BIN" ]; then
  log "installing Chrome for Testing"
  npx -y @puppeteer/browsers install chrome@stable --path "$BROWSERS"
  CHROME_BIN="$(find "$BROWSERS/chrome" -type f -path '*/chrome-linux64/chrome' 2>/dev/null | sort -V | tail -1 || true)"
fi
[ -n "$CHROME_BIN" ] || die "Chrome binary not found after install"

LIB_DIR="$DEPS/usr/lib/x86_64-linux-gnu"
missing_libs() { LD_LIBRARY_PATH="$LIB_DIR" ldd "$CHROME_BIN" 2>/dev/null | grep 'not found' || true; }

# 5. Debian shared libs and DejaVu fonts, extracted user-locally (no root needed).
MISSING="$(missing_libs)"
if [ -n "$MISSING" ] || [ ! -d "$FONTS_ROOT/usr/share/fonts/truetype/dejavu" ]; then
  log "preparing user-local apt metadata"
  mkdir -p "$APT_BASE/apt/lists/partial" "$APT_BASE/apt/cache/archives/partial" "$DEB_DIR" "$APT_BASE/fonts"
  APT_OPTS=(-o "Dir::State::lists=$APT_BASE/apt/lists" -o "Dir::Cache=$APT_BASE/apt/cache")
  apt-get "${APT_OPTS[@]}" update >/dev/null
  if [ -n "$MISSING" ]; then
    log "downloading and extracting Chrome shared libraries"
    (
      cd "$DEB_DIR"
      while read -r pkg; do
        case "$pkg" in ''|\#*) continue ;; esac
        apt-get "${APT_OPTS[@]}" download "$pkg" >/dev/null 2>&1 || printf '[setup] warn: unavailable package %s\n' "$pkg"
      done < "$ROOT/state/chrome-deps.txt"
    )
    for deb in "$DEB_DIR"/*.deb; do dpkg-deb -x "$deb" "$DEPS"; done
  fi
  if [ ! -d "$FONTS_ROOT/usr/share/fonts/truetype/dejavu" ]; then
    log "downloading and extracting DejaVu fonts"
    (
      cd "$APT_BASE/fonts"
      for pkg in fonts-dejavu-core fonts-dejavu-extra; do apt-get "${APT_OPTS[@]}" download "$pkg" >/dev/null; done
    )
    for deb in "$APT_BASE/fonts"/*.deb; do dpkg-deb -x "$deb" "$FONTS_ROOT"; done
  fi
fi
MISSING="$(missing_libs)"
[ -z "$MISSING" ] || die "Chrome still missing libraries: $MISSING"

# 6. Fontconfig and the Hallmark render wrapper.
sed -e "s#@FONTS@#$FONTS_ROOT/usr/share/fonts#g" -e "s#@CACHE@#$FONT_DIR#g" \
  "$ROOT/templates/fontconfig.conf" > "$FONT_DIR/fonts.conf"
sed "s#@CHROME@#$CHROME_BIN#g" "$ROOT/templates/chrome-render.sh" > "$BIN_DIR/chrome-render.sh"
chmod +x "$BIN_DIR/chrome-render.sh"

# 7. Skills and config.
log "assembling the 15 managed design skills"
SETUP_SRC="$SRC" SETUP_DST="$CFG/skills" SETUP_TEMPLATES="$ROOT/templates" \
  node "$ROOT/scripts/lib/assemble.mjs"
log "merging MCP servers into the OpenCode config"
node "$ROOT/scripts/lib/config.mjs" "$CFG/opencode.json" "$CHROME_BIN" "$LIB_DIR" "$(get paths.cd4Log)"

# 8. Verify the result.
log "verification"
bash "$ROOT/scripts/verify.sh"
