---
id: "01"
title: Context and the source post
status: reference
tags: [source-post, principles, anti-slop, fact-check]
updated: 2026-11-28
---

# 01 — Context and the source post

## Origin

The thread began with Jacob Perks' Medium article **"How to stop your frontend looking AI-generated"** (Bootcamp, 2026-08-02, <https://medium.com/design-bootcamp/how-to-stop-your-frontend-looking-ai-generated-efbb9681a6a2>).

Its premise: an interface can work perfectly and still look machine-generated. The author audited an AI-built UI, listed roughly thirty tells, then rebuilt it. The post is a checklist plus the skills used to find the problems.

## Fact-check

All repositories named in the post were verified as real and maintained on 2026-11-28:

| Repo | Role claimed in post | Verified |
|---|---|---|
| `jakubkrehel/skills` | Review set; `better-interface` coordinates six domain skills | Yes; 16 skills in repo, standard `SKILL.md` folders |
| `elayadesign/redesign-skill` | Audit existing site, fix in place, "Design Values" as source of truth | Yes; single `redesign-existing-projects/SKILL.md` |
| `Nutlope/hallmark` | Together AI anti-slop skill, 57 gates, themes, self-critique | Yes; v2.0.0, MIT, bundled `sloplint.mjs` |

The post also mentions `Nutlope/hallmark`, `imsaif/design-with-claude`, `rohitg00/awesome-claude-design`, `BehiSecc/awesome-claude-skills`, and `Nutlope/hallmark` as an anti-AI-slop skill from Together AI — all consistent with what was found. It does **not** mention `pbakaus/impeccable`, which the user noticed; that became a full addition later.

## The rules we took from the post

Summarised, not reproduced verbatim:

- **Fonts.** Avoid the default stack (Inter, Roboto, Arial, Open Sans, Helvetica). Prefer a deliberate face. No italics for emphasis, no weights above bold, snap sizes to a scale.
- **Colour.** Delete purple→indigo hero gradients. Flat colour plus texture (film grain via SVG `feTurbulence`, imagery, layering, tinted shadows) instead. Pick one temperature; one accent per site. Sample the palette from something real.
- **Layout.** Three equal cards in a row is the most generic container. Vary groupings, break symmetry, reserve real cards for real elevation, align card internals (fixed-height header, `min-h` descriptions, `mt-auto` CTAs). Use `min-height: 100dvh`, consistent shadow direction, and sensible stacking contexts.
- **Type.** `text-wrap: balance` on headings, `text-wrap: pretty` on paragraphs; sentence case everywhere; pair faces for contrast; use the concentric radius formula when a shape sits inside another.
- **Copy.** Em dashes, hype verbs ("elevate", "seamless", "unleash", "delve", "tapestry"), "Learn more", slogans that fit any business, round invented numbers, placeholder names, "Oops!" errors, and invented social proof are all tells. Name the outcome; write from specifics.
- **Icons and imagery.** Lucide/Feather/Material defaults and rocket/shield metaphors are overused. Generative imagery should be art-directed; explore in stills, commit once to video; do not "clean up" generated artwork into perfect geometry.
- **Accessibility.** Landmarks must be siblings (banner/main/contentinfo); auto-moving content needs a pause mechanism (WCAG 2.2.2); derive pause-button state from the media element's own events; wrap animations in `prefers-reduced-motion`; use `IntersectionObserver` instead of scroll listeners; implement hover, active, focus, loading, empty and error states.
- **Method.** Build first, review second. Review by domain, not by page. Every finding needs evidence and a location. Consolidate by root cause. Rank by severity. Fix in impact-per-risk order. Allow "zero findings, approve" as a valid result.

The article's own final warning mattered most: a design system applied without exception produces work identical to everyone else applying it. A decision you can justify is design; an unexamined default is not.

## Caveats we applied

- Hallmark's headline effectiveness figures come from its own linter and its own briefs. Its roadmap now lists cream paper, pill buttons and hairline layouts as *new* tells. Treat guardrails as a floor, not taste.
- The redesign skill's fixed "Design Values" prescribe values that **conflict** with Hallmark and Impeccable (tracked caps, gradient text, stock-photo URLs). That was a major reason it was later removed.
- Skills change. The method — evidence, domains, root cause, severity, justified exceptions — is the durable part.
