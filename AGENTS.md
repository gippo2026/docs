---
id: "00"
title: Agent entry point
status: current
tags: [entrypoint, routing, rules, opencode]
updated: 2026-12-03
---

# AGENTS.md — start here

This repo is the source of truth for an OpenCode setup: a 15-skill frontend-design toolkit plus the always-on Ponytail plugin (6 skills). It records *why* choices were made and *how* to rebuild the machine. OpenCode auto-loads this file; other agents should read it before touching anything.

## What to read, by question

| Question | Go to |
|---|---|
| What is installed, where, and at which version? | `state/stack.json` |
| Which skill handles this intent? | `state/skills.json` |
| Which document covers X? | `index.json` (or `scripts/search.sh X`) |
| How do I rebuild this from a clean machine? | `scripts/setup.sh` |
| Is the current machine still correct? | `scripts/verify.sh` |
| Human overview | `README.md` |

Narrative detail lives in `docs/`. Each file has frontmatter (`id`, `title`, `status`, `tags`, `updated`) and is listed in `index.json`. `status: reference` is durable guidance; `status: history` is a one-off chronology or validation run; `status: current` is actively maintained.

## Commands

```sh
bash scripts/setup.sh              # idempotent: install/repair everything
bash scripts/verify.sh             # check live machine against state/stack.json
bash scripts/search.sh sloplint    # full-text search, prints path:line
bash scripts/search.sh --tag mcp   # list docs by tag from index.json
```

`setup.sh` is safe to re-run: it only replaces the 21 managed skills, merges MCP servers into `opencode.json` without clobbering other entries, and skips steps already done. It never writes credentials.

## Rules for editing this repo

1. **No secrets.** Tokens, API keys and session IDs never enter a file, commit or stored git remote. Use inline credentials only when pushing.
2. **State files are authoritative.** `state/stack.json` and `state/skills.json` describe the live machine. If you change the machine, update them and re-run `verify.sh`. If `opencode.json` and `state/stack.json` disagree, `opencode.json` wins for live behaviour — fix the state file.
3. **New doc?** Add frontmatter, add an entry to `index.json`, and link it from `README.md`. Do not append an unindexed file.
4. **No pile-up.** Put durable facts in `state/*.json`, not in another narrative doc. Narrative docs explain *why*, state files record *what*.
5. **Managed skills only.** `scripts/setup.sh` owns exactly the 15 design skills and the Ponytail plugin's 6 skills. Other skills in the user's config are left alone.
6. **Evidence bar.** A claim about the setup needs a file:line or a command output. "Should work" is not verified.

## Layering (so agents don't pick the wrong tool)

- `ponytail` is always on: smallest complete change, reuse first, never cut validation/security/accessibility.
- `hallmark` builds new pages; `impeccable` fixes existing UI; `better-interface` reviews by domain; `design-toolkit` answers asset/licence questions only.
- `chrome-devtools` MCP verifies rendered output; `shadcn` MCP supplies components.
