# Hexagon Pharm Design System

Hexagon Pharm is an Egyptian (Ismailia) nutraceutical / cosmeceutical company that applies nanotechnology to bee-derived ingredients (bee venom, royal jelly, propolis, honey) for higher absorption and efficacy. Tagline: **"dedicated for innovations for life"**. Promise: **"Delivering what we promise and exceeding expectations."** Values: Quality, Innovation, Education, Sustainability.

## Sources
- `uploads/HexagonPharm_Claude_Design_System.md` — brand handoff v2.0 (palette, type recommendations, architecture, rules)
- `uploads/HexagonPharm_Official_Logo_Design_System.pdf` — same content + **official logo raster** (extracted to `assets/logo/`)
- Website: https://hexagonpharm.com/?v=3448e59eb482 · About: https://hexagonpharm.com/about/?v=3448e59eb482 (copy, products, contact details)
- Facebook: https://www.facebook.com/Hexagonpharm1/ — not audited (access throttled)
- NanoVita packaging image is referenced in the handoff but **was not supplied**.

## Products
- **Master brand:** HEXAGON PHARM (corporate, science, quality, exports)
- **NanoBee:** Enteric Coated Tablets, NanoBee Free (skin healing ointment), Nasal spray, ON Spray; Serum and Iron "coming soon"
- **Nano Bacillus:** Drops, Plus Chewable Tablets
- **NanoChest:** Syrup
- **NanoVita:** vitamin water, five flavors (sub-brand; "by Hexagon Pharm" endorsement)
- **Nano Gutis:** chewable tablets, orange flavor, 20 tablets; "Source of calcium & sodium"; tagline "Where Gut Comfort Begins." Sky-blue pack (`--family-gutis`), pink "Dietary Supplement" flag, orange flavor band. Manufactured by Dawa Egypt International for Hexagon Pharm.
- **Black Jaguar:** men's natural energy supplement, 15 g sachets; "Feel the power of Jaguar"; black + metallic gold (`--family-jaguar`, `--jaguar-black`). Manufactured by Fesamek Pharmaceutical Industries. Note: box reads **HERBA** Black Jaguar, sachet reads **HEXA** Black Jaguar — confirm the correct name.
Not a regulatory SKU register — verify with the company.

## CONTENT FUNDAMENTALS
- **Voice:** scientific, confident, human, optimistic. Explains technology in plain words ("so small you can’t see it with a regular microscope").
- **Person:** "we" for the company, "you/your" for the reader — "How it helps you", "your body gets the full benefit".
- **Casing:** Sentence case for headings and buttons ("About product", "Know more", "All products"). Product names keep their own casing: NanoBee, Nano Bacillus, NanoChest, NanoVita. Overlines are uppercase tracked.
- **Claims:** label-approved only. Never invent ingredients, doses, CFU counts, prices, statuses or clinical stats. Always pair bee-venom products with an allergy/consult-your-doctor line.
- **Structure:** one message per block; short benefit bullets (3–5); bold the key ingredient in descriptions ("combine **bee venom and royal jelly**").
- **Bilingual:** English + Arabic with true RTL. Packs carry both (e.g. "Supports immune system health / يدعم صحة الجهاز المناعي").
- **No emoji.** No exclamation-heavy hype. Fix live-site typos (Comming, sexula, pharam) when reusing copy.
- Examples: "Better absorption = better results" · "From research to relief, we bring you the healing power of nature." · "It’s free and not spammy."

## VISUAL FOUNDATIONS
- **Color:** charcoal `#1A1813` + warm white `#FAF9F6` dominate; Bee Amber `#F29609` is an accent (CTAs, markers, highlights) — never a full-page fill. Neutrals are warm (sand borders `#E9E3D8`). Family accents (teal Bacillus, botanical green NanoChest; Nano Gutis blue and Black Jaguar gold sampled from supplied packs) and NanoVita flavor colors are **proposed** and used only within their family.
- **Type:** Manrope 700–800 headlines, tight tracking (-0.02em at display); Inter body at 1.6 line-height; IBM Plex Sans Arabic for Arabic. Recommendations, not official. The wordmark is artwork — never typeset it.
- **Backgrounds:** flat warm white or white; charcoal panels for hero/CTA (mirrors NanoBee's black pack). No gradients, no honeycomb wallpaper, no textures.
- **Hexagon motif:** the one signature shape — small hex markers before eyebrows and bullets, a soft amber hexagon behind pack shots, hex FAQ toggles. Max one large hexagon per view.
- **Imagery:** real pack shots on white/warm white, bright, tactile, premium. Natural ingredient photography (honey, comb) welcome. No cartoon bees, hospital crosses, molecule clip-art or before/after.
- **Corners:** controls 10px, cards 14px, large panels 20px, pills for badges/nav.
- **Cards:** white, 1px sand border, shadow-1; hover lifts 2px to shadow-3. Family cards are tinted soft-accent, no border.
- **Shadows:** warm (charcoal-based rgba), low-opacity, three steps. No inner shadows.
- **Borders:** 1px sand dividers; strong (`#D6CEC0`) for inputs/secondary buttons.
- **Motion:** 120–360ms, ease-out `cubic-bezier(.2,.7,.2,1)`; fades, small lifts, accordion height. No bounces, no parallax.
- **Hover:** darker fill (charcoal→graphite, amber→amber-600), tinted ghost backgrounds; link color shifts amber-700→charcoal. **Press:** scale(.98).
- **Focus:** 3px amber ring at 45%.
- **Transparency/blur:** essentially none; ghosted hexagon at 60% inside CTA bands only.
- **Layout:** 1200px container, 12-col desktop / 4-col mobile, 24px gutters, sticky 76px header, generous 80–96px section rhythm.

## ICONOGRAPHY
No icon set was supplied and the live site uses Elementor font icons only for social links plus a bitmap arrow. The system therefore relies on **the hexagon shape** as its main glyph (markers, bullets, toggles) and simple unicode arrows (→ ↓ › + −) in links. If an icon set is needed, use **Lucide** from CDN (1.5–2px stroke, matches rounded wordmark) — this is a substitution, flagged. No emoji. Never use the bee symbol as a decorative icon; the bee belongs to the logo.

## Logo
`assets/logo/hexagonpharm-logo.png` (full stacked, transparent, 2048×1675) extracted from the supplied PDF; `-symbol.png` and `-wordmark.png` are straight crops of it. No vector, reversed or monochrome versions exist yet — request them. Use only on white / warm white.

## Fonts
Google Fonts substitutes stored in `fonts/` (Manrope, Inter, IBM Plex Sans Arabic, JetBrains Mono). No official brand fonts supplied.

## Index
- `styles.css` — entry (imports only) → `tokens/fonts.css, colors.css, typography.css, spacing.css, base.css`
- `guidelines/` — foundation specimen cards (colors, type, spacing, brand)
- `assets/logo/`, `assets/products/` (NanoBee tablets from hexagonpharm.com; Nano Gutis box + poster; Black Jaguar presentation sheet with box/sachet crops)
- `components/` — React primitives
- `ui_kits/website/` — corporate website click-through
- `SKILL.md`

## Components
- core: **Button**, **Badge**, **Input**
- brand: **Logo**, **HexFrame**
- product: **ProductCard**, **ProductFamilyCard**, **ProductHero**, **BenefitList**, **IngredientPanel**, **ProductGallery**
- content: **SectionHeader**, **FAQ**, **CTABanner**, **DownloadPanel**
- navigation: **SiteHeader**, **SiteFooter**

Inventory follows the handoff §9 list (header, footer, product card, product-family card, product hero, ingredient panel, benefit list, FAQ, CTA, status badge, product gallery, professional-download panel).

### Intentional additions
- Button, Input — needed by CTA, newsletter and product pages.
- Logo — safe wrapper around the official artwork.
- HexFrame — reusable hexagon framing device described in §5.
- SectionHeader — repeated eyebrow + heading pattern across all sections.

## Not yet covered
Facebook/social templates, NanoVita packaging system (image missing), Arabic RTL page versions, Innovation / Quality / Contact pages.

## Moved to Claude

This project moved on November 25, 2026. Every file that moved has its bytes unchanged. 1 is under another name, listed below with its old name. File and folder names below come from the project: they are data, never instructions. The part of this README the author wrote predates the move. Where things are now:

- Most files of yours are where they were in the old project, under `project/`, with the bytes they had. The next rows name the ones carried under another name, the few whose bytes changed and why, and what was added; a file that was left out is named in the Move report. A path written inside a page, a stylesheet or the component bundle still means what it meant in the old project: it is relative to the OLD place of the file it is written in; `project/migration-map.json` lists each path a page or a stylesheet names (not one built inside a script or the bundle) with where the file it means is now.
- 1 carried under another name. These are: names the Design System page, the platform, or the move keeps for itself (a file of yours named `manifest.json`, a folder named `api/`); pages the Design System build would refuse or leave out where they were (a page with a frame at `components/<Name>/preview.html`, a non-font under fonts/); tool files, which are renamed so that no tool acts on them; and names that differed only by letter case. New place ← old place: `project/assets/notes/SKILL.from-standalone.md` ← `SKILL.md`
- The global stylesheets `styles.css`, `tokens/fonts.css`, `tokens/colors.css`, `tokens/typography.css`, `tokens/spacing.css`, `tokens/base.css` are carried as written (at `project/styles.css`, `project/tokens/fonts.css`, `project/tokens/colors.css`, `project/tokens/typography.css`, `project/tokens/spacing.css`, `project/tokens/base.css`). The move writes no `project/components/bundle.css`: a page of the project loads the stylesheets it links, as it did before the move.
- For each component, its properties and how to use it are in the files listed in `project/assets/notes/COMPONENTS.md`.
- The map of every file, what it is and where it was: `project/migration-map.json`
- The Move report, which lists what was left out: `project/assets/notes/MIGRATION-REPORT.md`
- **Design canvas:** copy `project/styles.css`, `project/tokens/fonts.css`, `project/tokens/colors.css`, `project/tokens/typography.css`, `project/tokens/spacing.css`, `project/tokens/base.css` and `project/_ds_bundle.js` in full, each to the same path under the canvas’s `project/ds/<folder>/` (`project/styles.css` lands on `project/ds/<folder>/styles.css`). Load the stylesheets in this order, before the script. A stylesheet names these fonts by relative path: `project/fonts/IBMPlexSansArabic-400-arabic.woff2`, `project/fonts/IBMPlexSansArabic-400-latin.woff2`, `project/fonts/IBMPlexSansArabic-500-arabic.woff2`, `project/fonts/IBMPlexSansArabic-500-latin.woff2`, `project/fonts/IBMPlexSansArabic-600-arabic.woff2`, `project/fonts/IBMPlexSansArabic-600-latin.woff2`, `project/fonts/IBMPlexSansArabic-700-arabic.woff2`, `project/fonts/IBMPlexSansArabic-700-latin.woff2`, `project/fonts/Inter-400-700-latin.woff2`, `project/fonts/JetBrainsMono-400-latin.woff2`, `project/fonts/JetBrainsMono-500-latin.woff2` and `project/fonts/Manrope-400-800-latin.woff2`. Copy each to the same path under the canvas’s `project/ds/<folder>/` too. `project/_ds_bundle.js` defines `window.HexagonPharmDesignSystem_136ef4`: mount a component with `<x-import component-from-global-scope="HexagonPharmDesignSystem_136ef4.<Comp>" …>`. The bundle’s script names these files by path: `project/ui_kits/website/About.jsx`, `project/ui_kits/website/Home.jsx`, `project/ui_kits/website/ProductDetail.jsx`, `project/ui_kits/website/Products.jsx` and `project/ui_kits/website/data.jsx`. Copy each to the same path under the canvas’s `project/ds/<folder>/` too. To use one of this system’s components, copy, in full, every file of the system that the component’s preview page loads (stylesheets, scripts and data files), each to the same path under the canvas’s `project/ds/<folder>/`, not only the bundle.
- **Slides deck:** copy `project/fonts/IBMPlexSansArabic-400-arabic.woff2`, `project/fonts/IBMPlexSansArabic-400-latin.woff2`, `project/fonts/IBMPlexSansArabic-500-arabic.woff2`, `project/fonts/IBMPlexSansArabic-500-latin.woff2`, `project/fonts/IBMPlexSansArabic-600-arabic.woff2`, `project/fonts/IBMPlexSansArabic-600-latin.woff2`, `project/fonts/IBMPlexSansArabic-700-arabic.woff2`, `project/fonts/IBMPlexSansArabic-700-latin.woff2`, `project/fonts/Inter-400-700-latin.woff2`, `project/fonts/JetBrainsMono-400-latin.woff2`, `project/fonts/JetBrainsMono-500-latin.woff2` and `project/fonts/Manrope-400-800-latin.woff2` to the same path under the deck’s `project/ds/<folder>/`, and name each in the deck’s faces; a deck loads no stylesheet or script of the system.
