---
id: "06"
title: Usage playbook
status: reference
tags: [routing, workflows, usage, evidence]
updated: 2026-11-28
---

# 06 — Usage playbook

## Routing table

| User intent | Use | Do not use |
|---|---|---|
| "Build a new landing page / site" | `@hallmark` (optionally `@frontend-design` first for the pre-code calibration) | `impeccable` on the new design unless named; `redesign-existing-projects` is gone |
| "This existing site looks generic / fix it" | `@impeccable` → audit, polish, harden, then `detect` | `hallmark` refuses existing designs unless named |
| "Review this interface" | `@better-interface` — one ranked report across seven domains | Do not mutate source unless implementation was also requested |
| "Review my branch / PR / uncommitted changes" | `@interface-review` → hands verdict to `better-interface` | Do not invent a diff scope; resolve from git |
| "Which font / palette / icon / style should I use?" | `@design-toolkit` → catalog + licence notes | Do not let the catalog generate a whole page |
| "Show every state of this component" | `@state-machine` | `break` is for hostile inputs, not product states |
| "Stress-test this component with terrible content" | `@break` | `state-machine` keeps one state on screen at a time |
| "Add a button / dialog / data table" | shadcn MCP tools in a project with `components.json` | Third-party marketplaces with unknown licences |

## New page workflow

1. Confirm material and audience. No invented metrics, quotes, logos or reviews.
2. Run the `frontend-design` pre-code gate: token plan (4–6 colours, type roles, wireframe, alignment), then compare it against the 2026 tell list. Would a neighbouring prompt produce the same plan? If yes, change one decision and say which.
3. `hallmark` pre-flight → ask once → shape → deal a theme → build hero → build rest → `sloplint --render` until clean.
4. Verify in Chrome DevTools MCP: 320/375/768/1280, overflow, contrast, focus, reduced motion, console.
5. Hand back with the justified exceptions stated explicitly.

## Existing site workflow

1. `impeccable` pre-flight: read `DESIGN.md` / design.md, project tokens, framework, and the real product.
2. `audit` or `critique` — evidence with file and line, P0–P3.
3. Apply targeted fixes with `polish` / `harden` / `clarify` / `adapt` / `optimize`.
4. Run `.../impeccable/scripts/impeccable detect <path>`; fix every FAIL, waive REFLEX only with a recorded reason.
5. Re-verify in the browser at shipped widths. Do not call it done from source alone.

## Review workflow

1. `better-interface` resolves scope; if the request names a branch/PR/uncommitted changes, hand to `interface-review` first.
2. Recon: framework, styling system, tokens, viewports, preview command, project agent docs.
3. Load all seven domain skills and complete each pass; mark uninspectable domains `Not reviewed`.
4. Every finding: `path:line`, current implementation, why it fails, cheapest fix (delete → platform → reuse → correct value → add).
5. Consolidate by root cause, cap at 15, list all escalation triggers regardless of cap.
6. Verdict: `Block` or `Approve`. "Zero findings, approve" is valid.

## Choosing assets

1. Ask what the project already uses. Existing tokens/components/voice outrank external sources.
2. Fonts: check `catalog/data/google-font-licenses.json`; consider Fontshare faces and self-hosting via Fontsource. Verify the exact licence family before any subsetting.
3. Icons: choose one set (Phosphor for six weights/duotone, Tabler for coverage, Iconoir for a less-seen line language) and use it for the whole product.
4. Imagery: real product screenshots or the user's photos first; then Unsplash/Pexels/Wikimedia/Openverse with attribution and model-release caveats. Galleries are moodboards only.
5. Components: shadcn MCP from the official registry. Read `get_audit_checklist` after generating code.

## The evidence bar

- A finding without a location and the offending value is an opinion.
- A visual claim supported only by source is "Not verified" unless the result follows deterministically from declared values.
- A screenshot alone cannot support a code finding; inspect the rendered state and the source.
- A check you could not run is "Not verified", never a finding.
- Rank by user impact, not by how interesting the fix is.
- Justify every exception. "I kept this warm near-black because the brand is grounded in warmth" is a decision; "I never thought about my background colour" is a default.
