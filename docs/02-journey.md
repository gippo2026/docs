---
id: "02"
title: Journey
status: history
tags: [chronology, install, prune, research, ponytail]
updated: 2026-11-28
---

# 02 — Journey

How the setup went from "a list from a blog post" to a curated toolkit.

| Phase | What happened | Result |
|---|---|---|
| 1. Verify | Web-checked every repo named in the article. All real; Hallmark/Impeccable claims broadly accurate, with self-reported caveats. | Trust the post as a starting point, not authority. |
| 2. First install | Cloned `jakubkrehel/skills`, `elayadesign/redesign-skill`, `Nutlope/hallmark` into `~/.config/opencode/skills`. Installed **18 skills** from their `SKILL.md` folders. No config edits needed — OpenCode auto-discovers global skills. | Harness confirmed 11 auto-advertised skills. |
| 3. "Ain't Impeccable in it?" | Added `pbakaus/impeccable` v4.11.1, specifically its `.opencode/skills/impeccable` build. Its references hardcode `.opencode/skills/impeccable/scripts/...`, so 99 paths in 23 files were rewritten to the absolute global path. Launcher verified (`4.11.1`). | **19 skills.** |
| 4. Prune | Two parallel read-only audits: one compared Hallmark / Impeccable / redesign skill / better-interface; one compared the eight auxiliary Krehel skills. Cherry-picked from the findings. | **13 skills**; six archived. |
| 5. Deep research | Three parallel tracks: (a) top design skills we didn't have, (b) browser verification tooling, (c) design-system/asset goldmines. All returned ranked shortlists with evidence and licence flags. | A shortlist of candidates and a clear "skip" list. |
| 6. Elite set | Added `frontend-design` (tiny pre-code calibration) and a custom `design-toolkit` carrying only the best datasets/tooling knowledge. Installed headless Chrome + local system libs, `chrome-devtools-mcp`, `shadcn` MCP, and Python 3.13 via mise. | **15 skills**, 2 connected MCPs, verified browser and catalog. |
| 7. Documentation | This repo. | Full lore preserved. |
| 8. End-to-end validation | Ran the full stack on a real demo: `hallmark`, `better-interface` + seven domains, `impeccable detect`, browser MCP. Installed `puppeteer-core` and a Chrome wrapper so Hallmark's render tier could run; fixed a second round of findings. | Static and render sweeps both clean, one gate dismissed on the record. Documented in [09-end-to-end-validation.md](09-end-to-end-validation.md). |
| 9. Ponytail (2026-12-03) | Installed the global Ponytail plugin from `DietrichGebert/ponytail` on top of the finished design toolkit; verified plugin registration, the six skills and the command set. | 21 global skills total; the design layers, MCP servers and local tooling are unchanged. Documented in [10-ponytail.md](10-ponytail.md). |

## Why the prune mattered

The first install was broad on purpose: get everything, then review. The audits found:

- `redesign-existing-projects` was the shallowest option for "fix an existing site" and its fixed design values **contradicted** Hallmark's and Impeccable's floors.
- `variant`'s picker was nearly the same file as `state-machine`'s switcher; design-direction generation was already covered.
- `afk` made autonomous commits and depended on skills being trimmed.
- `upskill` was meta-tooling about agent habits and read all past prompts.
- `explain-interface` was unique but niche, with no browser MCP at the time.
- `build-design` hard-required a Figma MCP that does not exist here, and was auto-advertised — actively misleading.

After pruning, `impeccable`'s description was narrowed so it stops competing with Hallmark for new pages and with `better-interface` for read-only reviews, and dangling `variant` mentions in `break` and `state-machine` were repointed.

## Why the research phase mattered

The strongest discovery was negative: **all the design skills wanted a rendered browser and none existed here**. Installing browser verification unlocked every skill at once and was worth more than any additional skill. The second was realizing that the most popular catalog skill produced the most generic output in independent tests — so we kept its data and dropped its workflow.
