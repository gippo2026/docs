# Frontend design setup — lore and runbook

This repo records the full reasoning and setup behind our OpenCode frontend-design toolkit: where the ideas came from, what was installed, what was deliberately rejected, and how to use the result.

**Last updated:** 2026-12-03 · **OpenCode:** v2.4.3 · **Final state:** 15 design skills + 6 ponytail skills (one global plugin), 2 MCP servers, headless Chrome, Python 3.13 via mise.

> Paths in these docs describe the machine where the setup was built (`/home/vscode`). They are examples, not portable configuration. No credentials are stored here.

## Read in this order

| # | Document | What it holds |
|---|---|---|
| 01 | [Context and the source post](docs/01-context-and-post.md) | The Medium article that started it, fact-check, and the rules we took from it |
| 02 | [Journey](docs/02-journey.md) | Chronology: install → Impeccable → prune → deep research → elite set |
| 03 | [Skill inventory](docs/03-skill-inventory.md) | Every installed skill, why it survived, and what was archived |
| 04 | [Tooling and MCP](docs/04-tooling-and-mcp.md) | Exact browser/shadcn/Python setup, commands, and verification |
| 05 | [Research: goldmines](docs/05-research-goldmines.md) | The three deep-research tracks with evidence, ranking, and licence traps |
| 06 | [Usage playbook](docs/06-usage-playbook.md) | Routing table and concrete workflows |
| 07 | [Decisions and tradeoffs](docs/07-decisions-and-tradeoffs.md) | Decision log, conflicts resolved, what to revisit |
| 08 | [Licences and sources](docs/08-licences-and-sources.md) | Upstream URLs, licences, and attribution duties |
| 09 | [End-to-end validation](docs/09-end-to-end-validation.md) | The full-stack run on a real demo, the render tier, and what it caught |
| 10 | [Ponytail](docs/10-ponytail.md) | The always-on coding discipline: plugin install, levels, commands, and how it coexists with the design toolkit |

## One-line summary

Build with `hallmark`, fix with `impeccable`, review with `better-interface` (or `interface-review` for a diff), verify in a real browser with `chrome-devtools`, and pull components from `shadcn`. Ponytail is the always-on rule for writing the code at all: the smallest complete change, with no corners cut on validation, security or accessibility. Everything else is either a supporting reference or was left out on purpose.
