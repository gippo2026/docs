---
id: "03"
title: Skill inventory
status: reference
tags: [skills, inventory, routing, ponytail, dependency-graph]
updated: 2026-11-28
---

# 03 — Skill inventory

Final state: **21 global skills** — 15 design skills in `~/.config/opencode/skills` (auto-discovered, no config entry needed) plus 6 shipped by the Ponytail plugin in `~/.config/opencode/opencode.json`. See [10-ponytail.md](10-ponytail.md).

## Kept — the elite set

| Skill | Source | Role | Invocation |
|---|---|---|---|
| `hallmark` | `Nutlope/hallmark` v2.0.0 | New pages from a curated theme catalog; hard floor, fresh-context reviews, `sloplint` checker | Auto when asked to build/design a new page |
| `impeccable` | `pbakaus/impeccable` v4.11.1 | Existing UI audit → critique → fix → `detect` verification; `DESIGN.md` capture | Auto for audit/polish/critique of existing UI |
| `better-interface` | `jakubkrehel/skills` | Cross-domain review orchestrator; one ranked, evidence-based report | Auto for "review this interface" |
| `better-accessibility` | `jakubkrehel/skills` | WCAG 2.2 semantics, keyboard/focus, names, forms, motion, zoom | Domain skill; also loaded by `better-interface` |
| `better-colors` | `jakubkrehel/skills` | Palettes, semantic tokens, formats, rendered contrast measurement | Domain skill |
| `better-layout` | `jakubkrehel/skills` | Grouping, alignment, reading order, responsive structure, RTL and translation room | Domain skill |
| `better-motion` | `jakubkrehel/skills` | Whether to animate; exact durations, easing, scale, distance; enter/exit/drag recipes | Domain skill |
| `better-typography` | `jakubkrehel/skills` | Type scale, spacing, font loading, wrapping, punctuation, tabular figures | Domain skill |
| `better-ui` | `jakubkrehel/skills` | Radius formula, optical alignment, shadows, icon states | Domain skill |
| `better-writing` | `jakubkrehel/skills` | Labels, errors, empty states, confirmations, product voice | Domain skill |
| `interface-review` | `jakubkrehel/skills` | Review a **diff** (branch, PR, uncommitted); classifies Introduced / Regression / Pre-existing, hands verdict to `better-interface` | Explicit-only; ask for a change review |
| `state-machine` | `jakubkrehel/skills` | Throwaway page rendering every real product state with mock data + switcher | Explicit-only |
| `break` | `jakubkrehel/skills` | Hostile-input stress harness; one page, all scenarios, visible breaks only | Explicit-only |
| `frontend-design` | `anthropics/skills` | 9 KB pre-code calibration: write a compact token plan, then check it against a calibrated 2026 AI-tell list | Auto; lightweight and non-conflicting |
| `design-toolkit` | Custom (this setup) | Curated reference shelf: local UI/UX dataset, non-default fonts/icons, DESIGN.md/DTCG tooling, licence-safe imagery | Auto for "which font/palette/icon/source should I use"; it refuses whole-page work |

Seven Krehel skills (`afk`, `break`, `explain-interface`, `interface-review`, `state-machine`, `upskill`, `variant`) originally carried `disable-model-invocation: true`. Of those, only `interface-review`, `state-machine` and `break` survived.

## Archived — not deleted, but out of the active set

They were moved to a temporary archive during the prune. Treat the source repos as the durable copy.

| Skill | Why it left |
|---|---|
| `redesign-existing-projects` | Shallow single-file checklist; hardcoded design values conflict with Hallmark gate 67 / gate 2b and Impeccable's craft floor. Hallmark's `redesign` and Impeccable's fix commands cover the job more rigorously. |
| `variant` | Its picker and `state-machine`'s switcher are the same ~205-line file with identifiers swapped. Design directions are owned by Hallmark/Impeccable. |
| `afk` | Hours-long autonomous run making local commits with hidden `.afk/` notes; depends on skills that were trimmed. High-risk, niche. |
| `upskill` | Meta-tooling about agent workflow; reads every past prompt (secrets/PII risk), relies on subagents and multiple session stores. Not a design tool. |
| `explain-interface` | Unique but niche reverse-engineering; with no browser MCP it degraded to curl-only source reading. |
| `build-design` | Hard-depends on a Figma MCP that is not connected; instructed to stop and ask, yet was auto-advertised. |

Restore any of these only for a concrete need, with a narrow trigger. `build-design` in particular becomes useful the moment a Figma MCP is connected.

## Dependency graph (kept skills)

```
hallmark ─────────────── new pages + sloplint
impeccable ───────────── existing UI + detect + DESIGN.md
frontend-design ──────── pre-code calibration

better-interface ─┬─ better-accessibility
                  ├─ better-layout
                  ├─ better-writing
                  ├─ better-typography
                  ├─ better-colors
                  ├─ better-ui
                  └─ better-motion

interface-review ─────── hands verdict to better-interface
state-machine ─────────── component states workbench
break ─────────────────── hostile-input stress report
design-toolkit ────────── reference data, not a workflow
```

## Ponytail skills (always-on layer)

Added 2026-12-03. These come from the `ponytail` plugin, not from `skills/`; the plugin registers them and injects its ruleset into every turn. They govern *how code is written* and do not collide with the design skills above.

| Skill | Role | Invocation |
|---|---|---|
| `ponytail` | The core lazy-senior-dev ruleset: smallest complete change, reuse first, no cut corners on validation/security/accessibility | Auto, levels `lite` / `full` / `ultra` / `off` |
| `ponytail-review` | Review a change for bugs, safety, real load, missing tests, slow paths and what to cut; reads connected code | Explicit, `/ponytail-review` |
| `ponytail-audit` | Same check repo-wide, ranked, read-only | Explicit, `/ponytail-audit` |
| `ponytail-debt` | Harvest `shortcut:` comments into a debt ledger, read-only | Explicit, `/ponytail-debt` |
| `ponytail-gain` | Benchmark scoreboard | Explicit, `/ponytail-gain` |
| `ponytail-help` | Quick reference for levels and commands | Explicit, `/ponytail-help` |
