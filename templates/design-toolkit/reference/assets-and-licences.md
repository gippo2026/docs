# Assets and licences — quick reference

Condensed from the setup's research notes. Always verify the exact licence of the specific font/face/icon/file before shipping.

## Fonts

| Source | Licence | Trap |
|---|---|---|
| Fontshare | ITF FFL **or** SIL OFL, per face | FFL forbids subsetting, conversion, glyph/name/metadata edits, sublicensing and standalone redistribution. OFL allows modification/redistribution. Self-hosting is fine. |
| Fontsource | Tooling MIT; per-font, mostly OFL | Read the package README for the exact font. |
| Google Fonts | Mostly OFL | Safe but overused — verify in `catalog/data/google-font-licenses.json`. |
| Pangram Pangram | "Free to try" = personal use; commercial from ~$40 | Never infer commercial rights from marketing. |

## Icons

| Set | Licence | Note |
|---|---|---|
| Phosphor | MIT | Six weights incl. Duotone; keep copyright notice. |
| Tabler / Iconoir / Radix / Lucide / Heroicons | MIT / ISC | Safe; Lucide is the common AI default. |
| Font Awesome Free | CC BY 4.0 icons, OFL fonts, MIT code | Keep attribution comments. |
| SVG Repo | Custom | Per-icon exceptions; no resale as-is. Not a product system. |
| Remix Icon | Custom since v4.9.0 | No selling as a pack, no competing set, no logo use. |

## Imagery

| Source | Terms | Safe to ship? |
|---|---|---|
| Unsplash | Free commercial/non-commercial, no attribution required; no resale unmodified, no competing service. No model releases/indemnity. Unsplash+ forbids AI training and templates; API use needs visible attribution. | Yes, with caveats. |
| Pexels | Custom (not CC0): commercial use, no attribution, no resale unaltered, not as trademark. | Yes, with caveats. |
| Wikimedia Commons | Per file: PD, CC BY, CC BY-SA (Commons disallows NC/ND). | Per file, with attribution; CC BY-SA adaptations inherit share-alike. |
| Openverse | Aggregates openly licensed works with machine-readable licence metadata. | If the returned licence is honoured. |
| Mobbin / Godly / SiteInspire / Awwwards / Refero | Proprietary galleries of third-party brands. | **No** — reference only. |

## Components

| Source | Terms | Note |
|---|---|---|
| shadcn/ui | MIT | Official registry + MCP; copy-paste source. |
| coss ui / Origin UI | Only `apps/ui` and `apps/origin` MIT; monorepo AGPL-3.0 | Add only via shadcn registry URLs/docs. |
| Magic UI | MIT free tier; Pro $199 one-time | Marketing motion. |
| Aceternity UI | Proprietary; end-product use allowed, no resale/redistribution of source | Preserve the component-page licence. |
| React Bits | MIT + Commons Clause | Commercial products OK; no selling/sublicensing a port. |
| 21st.dev | Per-component, some "unknown"; credit link required; metered MCP | Check each item. |
| Tailwind Plus | Paid, per-seat, proprietary source | Tailwind CSS itself is MIT. |

## Utilities

- **Color.js** — MIT, from CSS Color spec editors. <https://colorjs.io/>
- **W3C Design Tokens format** — open standard, first stable 2025-10-28. <https://www.designtokens.org/tr/drafts/format/>
- **DESIGN.md spec** — Apache-2.0, alpha. <https://github.com/google-labs-code/design.md>
- **Dembrandt** — MIT; reverse-engineers a site into tokens/DESIGN.md. Only analyse sites you own or have permission to analyse.
- **Utopia** — free fluid type/space scale generator. <https://utopia.fyi/>
- **Hero Patterns** — CC BY 4.0, attribution required. <https://heropatterns.com>

No credentials belong in these files. Never add tokens, API keys or session IDs.
