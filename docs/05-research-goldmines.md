---
id: "05"
title: Research: goldmines
status: history
tags: [research, skills, assets, browser, licences]
updated: 2026-11-28
---

# 05 — Research: the goldmines

Three parallel deep-research tracks ran on 2026-11-28. Everything below is a distilled record; install counts and star counts are order-of-magnitude only and several directory pages were stale relative to upstream releases.

## Track A — design skills we did not have

### Must-add candidates

| Skill | Unique advantage | Evidence | Verdict |
|---|---|---|---|
| Anthropic `frontend-design` | A **pre-code ritual**: write a compact token system (4–6 colours, type roles, ASCII wireframe), then review that plan against a calibrated 2026 AI-tell list before writing code. Single 9.4 KB `SKILL.md`, zero dependencies, all security audits clean. | ~1.2M skills.sh installs; independent tests say it reliably moves models off defaults, though one 2026-11 test scored it below Hallmark/Impeccable. | **Added.** Cheap, no rule conflicts. |
| `Taste Skill` v2.5.1 (Leonxlnx) | The only genuine **build → browser-measure → blocking finish gate** (`gate.mjs`, four widths, consistency/perf checks). | ~838K installs; hotskills design #2; self-reported first blind round *lost* to no-skill, later rounds improved. | **Skipped.** 30–45 min and hundreds of thousands of tokens per build, opinionated house style, stale docs, non-clean security badges, heavy overlap with Impeccable + Hallmark's `sloplint`. |

### Worth-adding / partial take

| Skill | Unique advantage | Verdict |
|---|---|---|
| `ui-ux-pro-max` v2.15.0 | MIT dataset: ~80 styles, 194 industry profiles/palettes, 74 font pairings, 119 UX rules, 22 stack guides, local BM25 search, DTCG export. OpenCode CLI supported. | **Data taken, workflow rejected.** Independent same-brief tests called its output the most generic. Kept as greppable CSVs inside `design-toolkit`. |
| `huashu-design` | Six-candidate direction exploration, a **local appearance ledger** that avoids repeating your own past looks, fact-only `design_lint.py`, editable PPTX/MP4 export. | **Skipped** unless deck/video deliverables become real. 231 MB, Chinese-first docs, self-rated 80/100. |
| `auteur` | Four executable gates: `slopscan`, `motionqa`, `systemscan`, `chromadiff` (OKLCH drift). | **Skipped.** Cinematic/award-page niche, small adoption. |
| Vercel Labs `web-design-guidelines` | Pinned, SHA-checked snapshot of Vercel's interface guidelines; terse `file:line` findings. | **Skipped.** Impeccable audit + `better-accessibility` already cover it; some copy rules conflict with `better-writing`. |
| `anatomy` | Isometric SVG explainer machines with a geometry audit; first-class OpenCode install. | **Skipped.** Narrow technical-explainer niche, not UI design. |

### Skipped outright

`superdesign` (cloud canvas, login + ~$20/mo, no checker), `emilkowalski/skills` (direct overlap with `better-motion`), `unslop` (overlap, CC BY attribution, observed rewriting of numbers), `Owl-Listener/designer-skills` (specs/critique only), `suede-creator-skills` (self-scored, low adoption), `nexu-io/open-design` (daemon + bundled duplicates), `web-artifacts-builder` (artifact engineering, not design judgement).

## Track B — browser verification

| Option | Strength | Weakness |
|---|---|---|
| **Chrome DevTools MCP** (chosen) | Only tool with `get_css_styles`: computed values, matched cascade, source lines, resolved `var()`. Lighthouse a11y, real performance insights, rich emulation. | High context cost; needs a Chrome binary and container flags; telemetry/CrUX must be disabled. |
| `@playwright/mcp` (alternative) | More token-efficient, cross-browser, excellent a11y-tree snapshots and media emulation. | Computed styles need hand-written JS; no Lighthouse/CSS-cascade view. |
| Puppeteer MCP | — | Official server archived 2025-05-29. Not a serious 2026 option. |
| Browser Use / hosted cloud MCPs | Goal-driven or no local browser needed. | Vendor-run benchmarks, third-party egress/accounts/cost, no cascade-depth tool. |

**Blocker found:** the machine had no Chrome/Chromium, no Playwright cache, no DISPLAY. Node 26 and non-root were fine. Solved by installing Chrome for Testing and extracting Debian shared libraries into a user-local directory, then passing `--no-sandbox` / `--disable-dev-shm-usage` to the MCP-launched browser.

## Track C — asset and resource goldmines

Ranked top 8:

1. **shadcn/ui** — MIT copy-paste source, registry protocol, official MCP, 21 AI Elements patterns. Agent-friendly, no black box. Trap: third-party "shadcn" marketplaces have restrictive EULAs.
2. **ui-ux-pro-max data** — the strongest anti-generic dataset; broad catalog and local search. Data only, not a design authority.
3. **DESIGN.md spec + designmd.app** — persisted design intent, lint/diff/export CLI, 759 ready specs. Apache-2.0, alpha format. Brand-derived files are descriptions, not licensed brand assets.
4. **Dembrandt** — reverse-engineers a reference site into tokens, DESIGN.md and WCAG findings; MCP included. MIT. Only analyse sites you own or have permission to analyse.
5. **coss ui / Origin UI** — deepest free application-UI catalogue (comboboxes, data tables, calendars, steppers). Trap: monorepo is AGPL-3.0; only `apps/ui` and `apps/origin` are MIT.
6. **Layout UI** — every registry item carries machine-readable `meta.usage`, `meta.never`, `meta.tokens`. MIT but very new; treat as promising, not battle-tested.
7. **Fontshare** — foundry-grade free fonts; the cheapest way off the Inter/Geist monoculture. Trap: ITF-FFL fonts forbid subsetting/format conversion/modification; OFL fonts allow it.
8. **Phosphor Icons** — six weights including Duotone; MIT. Pick one icon language per product; do not mix with Lucide.

Also noted: Magic UI / Aceternity / React Bits / 21st.dev for marketing motion with licence traps; Fontsource for self-hosted open fonts; Utopia for fluid scales; Color.js for OKLCH/contrast; Unsplash/Pexels/Wikimedia/Openverse for imagery (each with conditions); Mobbin/Godly/SiteInspire/Awwwards as **moodboard only**.

Full licence notes live in [08-licences-and-sources.md](08-licences-and-sources.md).

## How the research changed the setup

- Browser verification was promoted above any additional skill — it unlocks everything already installed.
- The most popular design catalog was demoted from "skill" to "reference data".
- Taste Skill was rejected despite strong unique machinery, because its cost and house style would fight the rest of the stack.
- shadcn was added as an implementation-layer MCP because it overlaps **nothing** in the review/design layer.
