# OpenCode design toolkit + Ponytail — setup lore and runbook

This repo records the reasoning behind a frontend-design toolkit for OpenCode and the always-on Ponytail plugin, plus **machine-readable state and an installer** so an agent can pick it up or rebuild it without reading nine chronology docs.

**Last updated:** 2026-12-03 · **OpenCode:** v2.4.3 · **Final state:** 15 design skills + 6 Ponytail skills, 2 MCP servers, headless Chrome, Python 3.13 via mise.

> Paths describe the machine where this was built (`/home/vscode`). They are examples, not portable configuration. No credentials live in any file here.

## Start here

| You are… | Read |
|---|---|
| An agent in this repo | `AGENTS.md` — auto-loaded by OpenCode; routing, rules, commands |
| Looking for a specific fact | `index.json` + `scripts/search.sh <text>` or `--tag <tag>` |
| Rebuilding the machine | `scripts/setup.sh` — idempotent, merges config, never clobbers other skills |
| Checking a machine | `scripts/verify.sh` — read-only, live state vs `state/stack.json` |
| Asking which skill to use | `state/skills.json` — all 21 skills with intent, layer and invocation |
| A human wanting the story | the docs table below |

```sh
bash scripts/setup.sh                 # install or repair everything
bash scripts/verify.sh                # report PASS/FAIL, exit non-zero on failure
bash scripts/search.sh sloplint       # full-text, prints path:line
bash scripts/search.sh --tag mcp      # list indexed docs by tag
```

## Architecture

```
AGENTS.md          agent entry point (auto-loaded)
README.md          this file
index.json         searchable catalog of every document and artifact
state/
  stack.json       installed versions, paths, MCP config, sources, patches
  skills.json      21 managed skills: id, layer, source, role, trigger, invocation, path
  chrome-deps.txt  Debian packages extracted user-locally for Chrome
scripts/
  setup.sh         idempotent full installer
  verify.sh        live-vs-state verification
  search.sh        full-text and tag search
  lib/             skill assembler, config merger, JSON reader
templates/         design-toolkit skill, fontconfig, Chrome render wrapper
docs/01-10         narrative lore, each with frontmatter (id/title/status/tags/updated)
```

`state/*.json` is authoritative for *what is installed*; `docs/` explains *why*. If live config and state disagree, the live config (`~/.config/opencode/opencode.json`) wins and the state file should be fixed. Never append an unindexed document.

## Documents

| # | Document | What it holds |
|---|---|---|
| 01 | [Context and the source post](docs/01-context-and-post.md) | The Medium article that started it, fact-check, and the rules we took from it |
| 02 | [Journey](docs/02-journey.md) | Chronology: install → Impeccable → prune → deep research → elite set → Ponytail |
| 03 | [Skill inventory](docs/03-skill-inventory.md) | Every installed skill, why it survived, what was archived, and the Ponytail layer |
| 04 | [Tooling and MCP](docs/04-tooling-and-mcp.md) | Exact browser/shadcn/Python setup, fontconfig requirement, commands, and verification |
| 05 | [Research: goldmines](docs/05-research-goldmines.md) | The three deep-research tracks with evidence, ranking, and licence traps |
| 06 | [Usage playbook](docs/06-usage-playbook.md) | Routing table and concrete workflows |
| 07 | [Decisions and tradeoffs](docs/07-decisions-and-tradeoffs.md) | Decision log, conflicts resolved, what to revisit |
| 08 | [Licences and sources](docs/08-licences-and-sources.md) | Upstream URLs, licences, and attribution duties |
| 09 | [End-to-end validation](docs/09-end-to-end-validation.md) | The full-stack run on a real demo, the render tier, and what it caught |
| 10 | [Ponytail](docs/10-ponytail.md) | Plugin install, levels, commands, and coexistence with the design toolkit |

## One-line summary

Build with `hallmark`, fix with `impeccable`, review with `better-interface` (or `interface-review` for a diff), verify in a real browser with `chrome-devtools`, and pull components from `shadcn`. Ponytail is the always-on rule for writing the code at all: the smallest complete change, with no corners cut on validation, security or accessibility. Everything else is either a supporting reference or was left out on purpose.
