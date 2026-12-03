---
id: "09"
title: End-to-end validation
status: history
tags: [validation, render-tier, sloplint, evidence, contrast]
updated: 2026-11-28
---

# 09 — End-to-end validation

The full stack was exercised against a real artifact: the Hollow Point Relay sci-fi demo (`/home/vscode/scifi-demo`). This document is the meta-lore from that run — not the demo itself.

## Why this run existed

Everything before this was setup and research. The question was whether the locked-in toolkit actually changes output, or only sounds good in documentation. So a page was built, then handed to the whole stack rather than self-reviewed.

## The stack that ran

| Layer | What was actually invoked |
|---|---|
| Pre-code calibration | `frontend-design` — token plan reviewed against the 2026 tell list before writing code |
| New-page floor | `hallmark` — audit verb, `redesign.md` read first, OpenCode harness section checked |
| Cross-domain review | `better-interface` + all seven `better-*` domain skills |
| Deterministic check | `impeccable detect` (62 rules) and Hallmark `sloplint` (static, then render) |
| Rendered verification | `chrome-devtools` MCP — computed styles, emulation, screenshots, console |
| Implementation | shadcn MCP connected, but unused: no React project or `components.json` exists |

## Round 1: static findings

`impeccable detect` reported 5 anti-patterns. `sloplint` reported **5 FAIL / 3 REFLEX / 2 WARN**. The seven-domain review added one escalation trigger the static checkers did not own:

- **HIGH, WCAG 2.2.2** — the live clock updated every second with no pause mechanism. Fixed with a real `aria-pressed` pause/resume button whose state derives from the timer, not an optimistic boolean.

Other findings: animated `height` and `width`, a literal hover colour outside tokens, an em dash in the title, no Hallmark stamp, cramped aperture inset, 11.52–11.84px body text, mono labels, and a 20-word hero sentence. All were fixed in the project's own idiom.

After round 1: static `sloplint` clean, `impeccable detect` clean, browser clean. **That was not the end.**

## Round 2: the render tier

Hallmark's `--render` tier had initially printed *"render tier not run: no puppeteer-core found"*. That limitation was documented honestly. Then it was removed rather than accepted.

Setup needed three things:

1. `npm i -g puppeteer-core` — the render script resolves it locally, globally or through `HALLMARK_PUPPETEER`.
2. A wrapper `chrome-render.sh` because this container's Chrome needs `--no-sandbox --disable-dev-shm-usage`, which the render script does not pass by itself.
3. Environment for the browser: `CHROME_PATH` to the wrapper, `LD_LIBRARY_PATH` to the locally extracted Debian libraries, and `FONTCONFIG_FILE` to a config that points at locally installed DejaVu fonts.

```sh
CHROME_PATH=/home/vscode/scifi-demo/chrome-render.sh \
LD_LIBRARY_PATH=/home/vscode/.local/share/chrome-deps/usr/lib/x86_64-linux-gnu \
FONTCONFIG_FILE=/home/vscode/.local/share/fontconfig/fonts.conf \
node <skill-dir>/scripts/sloplint.mjs index.html --url http://127.0.0.1:8000/ --render
```

It produced 10 screenshots at 1280×800, 1440×900, 1920×1080 and 375px, then found four issues static analysis could not see:

| Gate | Evidence | Fix |
|---|---|---|
| 26a | `[1440px] nothing shows keyboard focus on "Tune aperture"` | The range input's box was under 4px tall, so the checker attributed focus to its label. Gave the input `height: 24px`; the ring now lands on the control. |
| 58 | Hero carried three text blocks before its actions | Deleted the hero status line. Headline, one sentence, actions remain. |
| 79 | 206px of nothing between hero content and the fold | Aligned hero content to the end and removed bottom padding, so the next section flows into the fold. |
| 59 | Smallest section gap 97px | Raised board padding to `clamp(4rem, 9vw, 8rem)`. |

Gate 77 (*three sections, hero and footer included*) was **dismissed on the record**, not silently ignored: this is a single-screen instrument demo, and a six-section landing strip would add padding, not information. The stamp carries `/* Hallmark · dismissed 77 · … */`.

Final: **0 FAIL / 0 REFLEX / 0 WARN / 1 DISMISSED** in both static and render tiers; `impeccable detect` clean; browser console clean.

## Evidence, not assertions

- Rendered contrast measured from computed styles, not guessed: paper/void **14.10**, muted/void **6.99**, signal/void **8.46**, void/signal **8.46**, paper/panel **13.11**, muted/panel **6.50**.
- 1280×800: `scrollWidth 1280 / clientWidth 1280`; headline top `363px`, CTA bottom `776px` — both inside the fold.
- 320px: `320 / 320`, no horizontal scroll.
- Dial at `68` → lock acquired, waveform `scaleY(1)`, aperture rotated. Channel `07` → power `64`, temperature `-37`, `aria-pressed` moved.
- Clock pause → `aria-pressed true`, label `resume`; resume restores it.
- All 16 tab stops checked by the render tier; focused primary button shows `outline: solid 2px rgb(233,161,59)`.
- Reduced-motion emulation → animation and transition durations `1e-05s`.

## The lessons worth keeping

1. **Static clean is not done.** The render tier found two real interaction/geometry defects after static lint and a browser pass had both gone green.
2. **Tiny inputs hide focus rings from checkers.** A sub-4px control made the checker inspect the label instead of the input. Give controls real boxes.
3. **The hero is a count, not a vibe.** Headline, one sentence, actions. A status line is a third text block, even when it is small and useful.
4. **Dead space is a Reflex, not a reason to write copy.** Move alignment and flow; do not fill the void with text.
5. **Gap gates fight each other.** Fixing dead space by shrinking section padding created a section-gap finding. Solve both together.
6. **Dismiss on the record.** A gate you overrule must carry a reason in the stamp, or it is just a default with extra steps.
7. **Document the limitation, then remove it.** "Render tier not run" was reported honestly in the first review; the second review exists because it was treated as a gap, not a footnote.

Full artifact-level report: `/home/vscode/scifi-demo/REVIEW.md`. Screenshots: `/home/vscode/scifi-demo/.hallmark/shots/`.
