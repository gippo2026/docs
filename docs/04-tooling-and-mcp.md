---
id: "04"
title: Tooling and MCP
status: reference
tags: [mcp, chrome, shadcn, python, tooling, verification, render-tier]
updated: 2026-11-28
---

# 04 — Tooling and MCP

Two global MCP servers in `~/.config/opencode/opencode.json`. Both verified connected.

## chrome-devtools (primary verification layer)

Version 1.14.0, official Chrome DevTools MCP. Chosen over Playwright MCP because it is the only option with `get_css_styles` (computed longhands, matched cascade with source lines, inherited/inline/custom properties) plus Lighthouse a11y and real DevTools performance insights.

Shape of the configured server (paths are machine-specific):

```jsonc
{
  "mcp": {
    "servers": {
      "chrome-devtools": {
        "type": "local",
        "command": [
          "npx", "-y", "chrome-devtools-mcp@latest",
          "--headless=true",
          "--isolated=true",
          "--log-file=/tmp/opencode/cd4a.log",
          "--chrome-arg=--no-sandbox",
          "--chrome-arg=--disable-dev-shm-usage",
          "--executable-path=/home/vscode/.local/share/browsers/chrome/linux-158.0.8127.88/chrome-linux64/chrome",
          "--viewport=1280x720",
          "--category-memory=false",
          "--no-usage-statistics",
          "--no-performance-crux",
          "--screenshot-format=jpeg",
          "--screenshot-quality=70",
          "--screenshot-max-width=1280",
          "--screenshot-max-height=900",
          "--idle-timeout=30m"
        ],
        "environment": {
          "LD_LIBRARY_PATH": "/home/vscode/.local/share/chrome-deps/usr/lib/x86_64-linux-gnu",
          "CHROME_DEVTOOLS_MCP_NO_USAGE_STATISTICS": "1"
        }
      }
    }
  }
}
```

Why the non-obvious flags:

- `--no-sandbox` / `--disable-dev-shm-usage`: this container lacks a usable sandbox and has a small `/dev/shm`; without them browser launch fails with `Target.setDiscoverTargets: Target closed`.
- `--no-usage-statistics` and `--no-performance-crux`: telemetry is on by default, and performance traces can send URLs to Google CrUX.
- `--category-memory=false`, JPEG screenshots and max-width/height: reduce context cost. A vendor benchmark measured a much higher median token cost for this MCP than for Playwright MCP; trimming categories matters.
- `--idle-timeout=30m`: frees the browser when unused.
- `--isolated=true`: temporary user-data-dir, cleaned up on close.

The browser itself is Chrome for Testing 158, installed with `@puppeteer/browsers`. Debian shared libraries it needed (X11, NSS, ATK, GBM, cairo, cups, pango and their transitive deps) were downloaded as `.deb` files and extracted into `~/.local/share/chrome-deps` — no root required. A `chrome-headless-shell` was also installed but the full Chrome binary is the one configured, because the MCP drives it over the DevTools pipe.

### Verification recipe

```
list_pages → navigate_page → take_snapshot → get_css_styles(uid, computedProperties)
           → resize_page / emulate(viewport) → take_screenshot
           → lighthouse_audit / evaluate_script / list_console_messages
```

`get_css_styles` requires a `uid` from `take_snapshot`, not a CSS selector. Verified end-to-end: navigated to a test page, read the a11y snapshot, and got computed `color: rgb(255,0,0)` plus `font-family: Georgia` with the matched inline rule and user-agent rule.

## shadcn (implementation layer)

```jsonc
{
  "mcp": {
    "servers": {
      "shadcn": { "type": "local", "command": ["npx", "-y", "shadcn@latest", "mcp"] }
    }
  }
}
```

Tools include `search_items_in_registries`, `view_items_in_registries`, `get_item_examples_from_registries`, `list_items_in_registries`, `get_project_registries`, `get_add_command_for_items` and `get_audit_checklist`.

**Requirement:** registry tools need a project `components.json`. In a new project run `npx shadcn@latest init` first. The global MCP configuration itself is fine. The default `shadcn` registry is MIT; third-party "shadcn"-branded marketplaces have separate licences.

## Python and the local catalog

Python **3.13.18** installed via `mise use -g python@3.13` (recorded in `~/.config/mise/config.toml`). The `design-toolkit` catalog lives at:

```
/home/vscode/.config/opencode/skills/design-toolkit/reference/catalog
```

Examples:

```
python3 .../catalog/scripts/search.py "brutalist editorial" --domain style
python3 .../catalog/scripts/search.py "fintech dashboard" --design-system --tokens dtcg
python3 .../catalog/scripts/search.py "error summary validation" --domain ux
```

Plain `grep` over `catalog/data/*.csv` also works and needs no runtime.

## Impeccable launcher patch

`pbakaus/impeccable` references `.opencode/skills/impeccable/scripts/...` throughout. Since it is installed globally under `~/.config/opencode/skills`, those paths would not resolve from a project directory. All 99 occurrences in 23 files were rewritten to the absolute global path. Verified: `scripts/impeccable --help` and `--version` → `4.11.1`.

## Hallmark render tier

`puppeteer-core` is installed globally (`npm i -g puppeteer-core`). The render tier also needs Chrome with two container flags; `chrome-render.sh` in the demo folder wraps the binary with `--no-sandbox --disable-dev-shm-usage`. Run it with the local library and font paths:

```sh
CHROME_PATH=/home/vscode/scifi-demo/chrome-render.sh \
LD_LIBRARY_PATH=/home/vscode/.local/share/chrome-deps/usr/lib/x86_64-linux-gnu \
FONTCONFIG_FILE=/home/vscode/.local/share/fontconfig/fonts.conf \
node /home/vscode/.config/opencode/skills/hallmark/scripts/sloplint.mjs \
  index.html --url http://127.0.0.1:8000/ --render
```

It writes ten screenshots into `.hallmark/shots` and grades gates at 1280, 1440, 1920 and 375px. A static pass can be clean while the render pass still finds focus and geometry defects — see [09-end-to-end-validation.md](09-end-to-end-validation.md).

## Verification checklist before declaring a UI done

1. Run `hallmark`'s `sloplint` (new page) or Impeccable's `impeccable detect` (existing UI).
2. Check the rendered page in Chrome DevTools MCP at 320, 375, 768 and 1280+ widths; look for `scrollWidth > clientWidth`.
3. `get_css_styles` on interactive elements: accessible name, visible focus, computed contrast.
4. `emulate` reduced motion and forced colours; confirm content stays visible.
5. Read console and network messages.
6. Check hover, active, focus, loading, empty and error states with `state-machine` / `break` when those states matter.
7. Report evidence with `file:line` and the observed value; a source-only visual claim is not evidence.
