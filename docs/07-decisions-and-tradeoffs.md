---
id: "07"
title: Decisions and tradeoffs
status: reference
tags: [decisions, tradeoffs, conflicts, revisit]
updated: 2026-11-28
---

# 07 — Decisions and tradeoffs

| Decision | Why | Rejected alternative |
|---|---|---|
| Install all three post-repos first, then prune | The article's value is the method; broad exposure made the comparison concrete. | Curating from reading alone — would have hidden the conflicts between the value sets. |
| Add Impeccable when asked | It is a different category: deterministic detector, 20+ commands, `DESIGN.md` capture. | Leaving the post's blind spot unaddressed. |
| Remove `redesign-existing-projects` | Shallow single file; its values conflict with Hallmark gate 67 (tracked caps), gate 2b (gradient text) and stock-URL rules. | Keeping it as a third "fix" workflow with contradictory instructions. |
| Remove `variant`, keep `state-machine` + `break` | Their picker/switcher plumbing is essentially the same file; the two kept skills produce different artifacts (workbench vs stress report). | Three near-identical component harnesses. |
| Remove `afk`, `upskill`, `explain-interface`, `build-design` | Risk, meta-scope, niche-without-browser, and a hard Figma dependency that was auto-advertised. | Carrying hidden commands and misleading triggers. |
| Narrow Impeccable's description | It claimed new-page design and read-only review, colliding with Hallmark and `better-interface`. | Two broad auto-advertised skills competing for the same prompt. |
| Patch dangling `variant` references in `break` / `state-machine` | Archived skills must not be recommended by live skills. | Leaving instructions pointing at IDs that no longer exist. |
| Install browser verification before more skills | Every design skill degrades without a rendered browser; this unlocked all of them at once. | Adding Taste Skill or other checkers with no way to verify output. |
| Prefer Chrome DevTools MCP over Playwright MCP | `get_css_styles` + Lighthouse + real traces are unique; Playwright is lighter but needs hand-written JS for computed styles. | Playwright MCP as primary. Keep it as the fallback if context cost becomes painful. |
| Keep only the `ui-ux-pro-max` data | Independent same-brief tests found its generated output the most generic. Its dataset is genuinely useful. | Installing its auto-generating skill and letting it pick the design. |
| Add `frontend-design` despite overlap | 9 KB, zero dependencies, calibrated tell list; the pre-code gate is not owned by Hallmark. | Relying only on Hallmark's floor. |
| Build a custom `design-toolkit` skill | Lets us carry datasets and licence knowledge without the lame workflows and token overhead of their parent projects. | Installing four more broad skills with overlapping triggers. |
| Skip Taste Skill | Real finish gate, but 30–45 min / hundreds of thousands of tokens, opinionated house style, stale docs, security-badge warnings. | Adding a third gate alongside `sloplint` and `detect`. |
| Install `puppeteer-core` and run Hallmark's render tier | Static lint and the browser MCP had both gone green, yet the render pass found two real focus/geometry defects. "Render tier not run" was a gap, not a footnote. | Accepting a static-only pass as sufficient. |
| Wrap Chrome for the render tier | The render script does not pass `--no-sandbox` / `--disable-dev-shm-usage`, which this container requires. | Patching the skill's script or granting broader permissions. |
| Dismiss gate 77 on the record | The demo is a single-screen instrument; six marketing sections would be padding, not information. | Inventing sections to silence the gate, or leaving it open as noise. |

## Conflicts found and resolved

- **Design values:** the redesign skill prescribed positive tracking on small caps, gradient hero-heading text and `picsum.photos` fallbacks — all banned or warned against by Hallmark/Impeccable. Resolved by removing that skill.
- **Skill IDs:** no collisions; 18 → 19 → 13 → 15 skills, all with distinct IDs.
- **Absolute paths:** Impeccable assumed a project-local `.opencode/skills` layout. Patched to the global path.
- **OpenCode v2 config:** several upstream docs show the old v1 MCP shape (`mcpServers` / direct keys). We used `mcp.servers` and the `opencode mcp add --global` CLI.
- **Container browser launch:** MCP's default launch failed with `Target closed`; `--no-sandbox` and `--disable-dev-shm-usage` fixed it.

## Revisit triggers

- **Figma MCP connected** → restore `build-design`.
- **Context cost from Chrome DevTools MCP becomes painful** → switch to `@playwright/mcp`, or use `--slim`.
- **A real need for deck/video deliverables** → evaluate `huashu-design`.
- **Cinematic award-style pages become routine** → evaluate `auteur`'s four executable gates.
- **A design system must be shared across sessions/projects** → adopt `DESIGN.md` as the single source and reconcile Hallmark's `design.md` pre-flight with Impeccable's `DESIGN.md`.

## The durable principle

The skills will change; the method will not. Build first, review second. Review by domain, not by page. Every finding needs evidence and a location. Consolidate by root cause. Rank by severity. Fix in impact-per-risk order. Let the review return nothing. Justify every exception.
