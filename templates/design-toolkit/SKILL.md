---
name: design-toolkit
description: "Reference shelf for interface decisions: which font, palette, icon set, style, UX pattern or licence-safe source to use. Searches the bundled local UI/UX catalog and records asset licences. It does NOT generate a whole page; for that use hallmark (new) or impeccable (existing)."
---

# Design toolkit — reference, not a workflow

This skill answers **"what should I use?"**, not "build it for me". Every answer must end in a concrete, justified choice plus any licence obligation. If the user wants a whole page built, hand off to `hallmark` (new page) or `impeccable` (existing UI).

## First question: what does the project already use?

Existing tokens, components and voice outrank anything in this catalog. Read them before suggesting external sources.

## The catalog

Local copy of the MIT-licensed `ui-ux-pro-max` dataset (data only — its auto-generating workflow was deliberately not installed because independent same-brief tests found its output generic). Catalog root:

```
/home/vscode/.config/opencode/skills/design-toolkit/reference/catalog
```

Domains: `style`, `color`, `chart`, `landing`, `product`, `ux`, `typography`, `google-fonts`, `icons`, `gsap`, `react`, `web`.

```sh
CAT=/home/vscode/.config/opencode/skills/design-toolkit/reference/catalog
python3 "$CAT/scripts/search.py" "brutalist editorial" --domain style
python3 "$CAT/scripts/search.py" "fintech dashboard" --design-system --tokens dtcg
python3 "$CAT/scripts/search.py" "error summary validation" --domain ux
```

Plain grep over `catalog/data/*.csv` needs no runtime and works just as well:

```sh
grep -i 'brutalist' "$CAT/data/styles.csv"
```

Useful data files: `styles.csv`, `colors.csv`, `typography.csv`, `google-fonts.csv`, `google-font-licenses.json`, `icons.csv`, `phosphor-icons-upstream.json`, `ux-guidelines.csv`, `landing.csv`, `products.csv`, `charts.csv`, `motion.csv`, `stacks/`.

## Picking assets

- **Fonts.** Check `data/google-font-licenses.json` first. Google Fonts are mostly OFL (safe but overused). Fontshare gives foundry-grade faces off the Inter/Geist monoculture — per face it is either ITF Free Font License or SIL OFL; FFL forbids subsetting, conversion and modification, OFL allows them. Fontsource is a safe way to self-host. Verify the exact licence family before any subsetting.
- **Icons.** Choose ONE set for the whole product. Phosphor (MIT, six weights incl. Duotone, keep notice) for range; Tabler or Iconoir for coverage and a less-seen line language; Radix/Heroicons/Lucide are safe defaults, but Lucide is the common AI tell. Never mix with another set. Avoid SVG Repo and Remix Icon as a product system.
- **Imagery.** Real product screenshots or the user's photos first. Then Unsplash / Pexels / Wikimedia / Openverse with attribution and model-release caveats. Mobbin, Godly, SiteInspire, Awwwards and Refero are **moodboards only** — never ship their images.
- **Components.** Use the `shadcn` MCP against the official MIT registry in a project with `components.json`. Do not pull from third-party "shadcn" marketplaces with unknown licences. coss ui / Origin UI are MIT only in `apps/ui` and `apps/origin` (monorepo is AGPL-3.0).

See `reference/assets-and-licences.md` for the full licence table and traps.

## Evidence bar

A suggestion without a reason and a licence note is an opinion. Say why this face/set/source fits the product, name the tradeoff, and state any attribution duty. "It looks nice" is not a decision; a decision you can justify is.
