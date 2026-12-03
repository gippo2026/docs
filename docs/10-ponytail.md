---
id: "10"
title: Ponytail
status: current
tags: [ponytail, plugin, commands, skills, opencode]
updated: 2026-12-03
---

# 10 — Ponytail: the always-on coding discipline

Added 2026-12-03 at the user's request, using the source repo <https://github.com/DietrichGebert/ponytail>. This document records the install and how it coexists with the frontend-design toolkit; the upstream README is the authority on the method itself.

## What it is

Ponytail is one prompt — `skills/ponytail/SKILL.md`, a compact "lazy senior developer" ruleset — delivered to many agents through adapters. Its rule is not "fewest tokens": write only what the task needs, and never cut validation, error handling, security or accessibility. The small diff is a side effect of necessity, not golfing.

## Install used here

OpenCode's documented path for this repo is a **global plugin** from the official npm distribution of that GitHub repository (MIT, v5.3.3):

```sh
opencode plugin add @dietrichgebert/ponytail
```

That added one entry to `~/.config/opencode/opencode.json`, leaving the existing `mcp.servers` block untouched:

```jsonc
{ "plugins": ["@dietrichgebert/ponytail"] }
```

The npm package is the published form of the GitHub repo (`main: ./.opencode/plugins/ponytail.mjs`). Installing from a raw checkout instead would mean pointing a project `opencode.json` at an absolute `.opencode/plugins` directory; the global package avoids that. OpenCode 2 requires a **directory** path for local plugins, not a file.

## What the plugin does

- Injects the ponytail ruleset into every chat's system prompt at the active level.
- Registers six slash commands and six skills (the plugin reads the command files from its own `package/.opencode/command/` and skills from `package/skills/`).
- Persists mode switches in `~/.config/opencode/.ponytail-active`. No file exists here yet, so the default level applies.
- Optional overrides, none used: `~/.config/ponytail/config.json` or `PONYTAIL_DEFAULT_MODE`.

| Level | Behaviour |
|---|---|
| `lite` | Light version of the ruleset. |
| `full` (default) | The complete ruleset; this is the level active in this session. |
| `ultra` | For when the codebase has wronged you personally. |
| `off` | Persisted and silent; `/ponytail` with no argument turns it back on at the default. |

| Command | Use |
|---|---|
| `/ponytail [lite\|full\|ultra\|off]` | Set or report the intensity. |
| `/ponytail-review` | Review a change: logic, safety, real load, tests on risky paths, speed, and what to cut. Reads connected code, not only the diff. |
| `/ponytail-audit` | Same check for the whole repo, most important first. Read-only. |
| `/ponytail-debt` | Harvest `shortcut:` comments into a debt ledger. Read-only. |
| `/ponytail-gain` | Show ponytail's measured benchmark savings. |
| `/ponytail-help` | Quick reference for levels, skills and commands. |

The six skills mirror the commands (`ponytail`, `ponytail-review`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`) and are auto-discovered by OpenCode. There are no skill-ID collisions with the design toolkit.

## How it coexists with the design toolkit

The two layers answer different questions and do not overlap:

- **Ponytail** is always on and governs *how code is written*: smallest complete change, reuse first, no needless abstraction, no cut corners on validation/security/accessibility.
- **`hallmark` / `impeccable` / `better-*` / `design-toolkit`** are intent-triggered and govern *what the interface looks like and how it is verified*.

Total global skills after this addition: **21** (15 design + 6 ponytail). The 2 MCP servers, Chrome install, Python 3.13 and Impeccable path patches from the earlier phases are unchanged. Ponytail's ruleset is appended to the system prompt each turn; design skills still load only for their own intents.

## Verification performed

- `opencode plugin add` reported the plugin installed and wrote `plugins` into the global config.
- `opencode plugin list` reports `ponytail 5.3.3 @dietrichgebert/ponytail`.
- The harness advertised all six ponytail skills immediately after install.
- Plugin source confirmed it registers commands, skills and the per-turn system instruction.

## Security note

The GitHub token used to publish this repository is deliberately **not** included in any file here, and the git remote stays configured without it. Do not add tokens, API keys or session IDs to future documentation commits.
