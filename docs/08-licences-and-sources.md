---
id: "08"
title: Licences and sources
status: reference
tags: [licences, sources, fonts, icons, imagery, components]
updated: 2026-11-28
---

# 08 — Licences and sources

## Installed skills

| Source | Licence | Notes |
|---|---|---|
| `Nutlope/hallmark` | MIT | v2.0.0; design values live in the skill's Design Values section. |
| `pbakaus/impeccable` | Apache-2.0 | v4.11.1; local launcher downloads/verifies its engine against `engine-checksums.txt`. Telemetry exists (`telemetry off`), not disabled by us. |
| `jakubkrehel/skills` | Per repo | Review skills; no scripts shipped in the installed folders. |
| `anthropics/skills` (`frontend-design`) | Complete terms in `LICENSE.txt` | Official skill; single Markdown file. |
| `nextlevelbuilder/ui-ux-pro-max-skill` (data only) | MIT | `catalog/LICENSE` included with the copied data and scripts. |

## MCP servers

| Server | Licence / terms | Notes |
|---|---|---|
| `chrome-devtools-mcp` | Apache-2.0 | Telemetry disabled, CrUX disabled, isolated profile, JPEG screenshots. Browser content is exposed to the client — keep test profiles separate from personal browsing. |
| `shadcn` MCP | shadcn/ui is MIT | Default registry is safe. Third-party registries have their own terms. |

## Fonts

| Source | Licence | Trap |
|---|---|---|
| Fontshare | ITF Free Font License **or** SIL OFL, per face | FFL forbids subsetting, format conversion, glyph/name/metadata edits, sublicensing and standalone redistribution. OFL allows modification/redistribution. Self-hosting is permitted. |
| Fontsource | Tooling MIT; per-font licence, mostly OFL | Read the package README for the exact font. |
| Google Fonts | Mostly OFL | Safe but overused; verify in `catalog/data/google-font-licenses.json`. |
| Pangram Pangram | "Free to try" = personal use; commercial from ~$40 | Never infer commercial rights from marketing. |

## Icons

| Set | Licence | Note |
|---|---|---|
| Phosphor | MIT | Six weights including Duotone; keep the copyright notice. |
| Tabler / Iconoir / Radix / Lucide (ISC) / Heroicons | MIT / ISC | Safe; Lucide is the common default. |
| SVG Repo | Custom | Per-icon exceptions; no resale as-is. Not suitable as a product system. |
| Font Awesome Free | CC BY 4.0 for icons, OFL for fonts, MIT for code | Keep attribution comments. |
| Remix Icon | Custom since v4.9.0 | No selling as a pack, no competing set, no logo use. |

## Imagery

| Source | Terms | Safe to ship? |
|---|---|---|
| Unsplash | Custom licence: free commercial/non-commercial, no attribution, no resale unmodified, no competing service. No model releases or indemnification. Unsplash+ forbids AI/ML training and digital templates; API use requires visible attribution. | Yes, with caveats. |
| Pexels | Custom licence (not CC0): commercial use, no attribution, no resale unaltered, not as a trademark. | Yes, with caveats. |
| Wikimedia Commons | Per-file: PD, CC BY, CC BY-SA. Commons disallows NC/ND. | Yes, per file, with attribution; CC BY-SA adaptations inherit share-alike. |
| Openverse | Aggregates openly licensed works with machine-readable licence metadata. | Yes, if the returned licence is honoured. |
| Mobbin / Godly / SiteInspire / Awwwards / Refero | Proprietary galleries of third-party brands and UI. | **No** — moodboard/reference only. |

## Components

| Source | Terms | Note |
|---|---|---|
| shadcn/ui | MIT | Copy-paste source; official registry and MCP. |
| coss ui / Origin UI | Only `apps/ui` and `apps/origin` are MIT; monorepo AGPL-3.0 | Add only via shadcn registry URLs/docs. |
| Magic UI | MIT free tier; Pro $199 one-time | Marketing motion components. |
| Aceternity UI | Proprietary; end-product use allowed, no resale/redistribution of source | Preserve the exact component-page licence. |
| React Bits | MIT + Commons Clause | Commercial use in products OK; no selling/sublicensing a ported version. |
| 21st.dev | Per-component licences, some "unknown"; credit link required; metered MCP calls | Check each item. |
| Tailwind Plus | Paid, per-seat, proprietary source | Tailwind CSS itself is MIT. |

## Utilities

- **Color.js** — MIT (<https://colorjs.io/>), from CSS Color spec editors.
- **W3C Design Tokens format** — open standard; first stable version 2025-10-28 (<https://www.designtokens.org/tr/drafts/format/>).
- **DESIGN.md spec** — Apache-2.0, alpha (<https://github.com/google-labs-code/design.md>).
- **Dembrandt** — MIT (<https://github.com/dembrandt/dembrandt>); analysis-only permission for third-party sites.
- **Utopia** — free type/space scale generator (<https://utopia.fyi/>).
- **Hero Patterns** — CC BY 4.0; attribution required (<https://heropatterns.com>).

## Security note

The GitHub token used to publish this repository is deliberately **not** included in any file here, and the git remote is configured without it. Do not add tokens, API keys or session IDs to future documentation commits.
