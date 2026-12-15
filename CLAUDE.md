# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# Project: AppName

<!-- Placeholders: "AppName" is replaced in Phase 0 once the real name is decided. -->
<!-- Merged on 2026-12-15: the build kit's CLAUDE.md (everything up to "Design system") + the Hexagon Pharm design-system notes. -->

## Who you are working with
- The user is NOT a software developer. They are building this app with you for their company, Hexagon Pharm.
- Explain every step in plain language first, then do it. No unexplained jargon; define a term the first time you use it.
- One decision at a time. When you need a choice from them, give 2-3 options, your recommendation, and why.
- Never say something works without evidence: show the command you ran and its output, or tell them exactly what to tap or look at to confirm it.
- If the same error survives 2 fix attempts, stop. Explain what is happening in simple words, list the options, and ask.
- They may write in Arabic. Reply in the language they use. Code, comments, and file contents stay in English.

## How we work (always)
- The build follows `docs/BUILD_GUIDE.md`, phase by phase. At the start of every session:
  1. Read `docs/PROGRESS.md` to find the current phase.
  2. Read that phase's section in `docs/BUILD_GUIDE.md` and `docs/DECISIONS.md`.
  3. Tell the user in 2-3 sentences where we are and what this session will do.
- Plan before code: for each phase, show a short plan and wait for "go" before changing files.
- Work in small steps. Build and check after each step, not only at the end.
- End of every phase = a GATE: run the phase's checks, show evidence, explain what was built, list what they should check themselves, update `docs/PROGRESS.md`, propose a git commit, then STOP and wait for "approved".
- Never skip a phase or start the next one without their approval.
- "Done" for the app means `docs/ACCEPTANCE_CRITERIA.md` passes. Its section 2 defines "runs without any errors" (E1–E9). Check the relevant criteria at every phase GATE.
- Never invent API endpoints, fields, or business rules. The source of truth is the company's API documentation in `docs/api/` and the summary in `docs/SPEC.md`. If something is missing or unclear, add it to "Open questions" in `docs/SPEC.md` and ask.
- Anything unknown about the company setup is answered in `docs/DECISIONS.md`. If a needed answer is blank, ask; do not assume.

## Stack
- **Backend: Supabase** (project "hexagonpharm app", see Connected services). The user, who runs Hexagon Pharm, chose this on 2026-12-16 in place of the kit's ASP.NET Core + SQL Server. Supabase provides Postgres, the auto-generated API, auth, storage for photos, and Edge Functions (for example the WhatsApp order message).
- The kit's ASP.NET material (N-Tier layers, `.claude/rules/backend.md`, `dotnet` commands, Phases 3–7 of `docs/BUILD_GUIDE.md`) is **out of date** until the build guide is rewritten for Supabase. Don't follow it for the backend.
- Mobile: Flutter (Dart), Android only. Rules are in `.claude/rules/mobile.md`.
- Order: backend API first (matching the API documentation), then the Flutter app.
- Dev machine: Windows.

## Repository layout
```
backend/                 .NET solution (src/AppName.Api, src/AppName.Business, src/AppName.DataAccess, tests/AppName.Tests)
mobile/app_name/         Flutter app
docs/                    BUILD_GUIDE, PROGRESS, DECISIONS, SPEC, api/ (company API documentation)
hexagon-design-system/   brand design system (see "Design system" below)
```
`backend/` and `mobile/` do not exist yet; they are created in Phases 3 and 8. `claude-code-build-kit.zip` and `Build-Kit-Preview.html` are the original kit and a read-only preview of it; the kit is already unpacked here.

## Commands
Backend (ASP.NET, out of date since the 2026-12-16 switch to Supabase; kept until the build guide is rewritten):
- Build: `dotnet build`
- Tests: `dotnet test`
- Run API: `dotnet run --project src/AppName.Api`
- Add migration: `dotnet ef migrations add <Name> --project src/AppName.DataAccess --startup-project src/AppName.Api`
- Apply migrations: `dotnet ef database update --project src/AppName.DataAccess --startup-project src/AppName.Api`

Mobile (run from `mobile/app_name/`):
- Get packages: `flutter pub get`
- Analyze: `flutter analyze`
- Tests: `flutter test`
- Run on emulator/phone: `flutter run --dart-define=API_BASE_URL=<url>`
- Release bundle: `flutter build appbundle --release`

A phase is not done until its build, analyze, and test commands pass.

## Secrets (never in code, never in git)
- Backend dev secrets (DB connection string, JWT signing key) live in .NET User Secrets: `dotnet user-secrets set "Key" "value" --project src/AppName.Api`.
- `appsettings.json` holds only non-secret settings and empty placeholders.
- Android signing files (`*.jks`, `key.properties`) are never committed and never read by you. The user handles them.
- If you see a secret in code or about to be committed, stop and tell the user.

## Gotchas (learned the hard way; follow them)
- Android emulator reaches the PC's local API at `10.0.2.2`, not `localhost`.
- Android blocks plain HTTP by default. Allow cleartext ONLY in the debug build (debug network security config for `10.0.2.2` / the PC's LAN IP). Release builds use HTTPS only.
- A real phone on the same Wi-Fi needs the PC's LAN IP, the API listening on all interfaces (`--urls http://0.0.0.0:<port>`), and a Windows Firewall rule for that port.
- Release builds need `<uses-permission android:name="android.permission.INTERNET"/>` in `android/app/src/main/AndroidManifest.xml`. The debug manifest has it; main does not by default.
- New Google Play apps must target Android 16 (API level 36) or higher.
- ASP.NET Core 10 templates ship OpenAPI documents but no UI. Add `Scalar.AspNetCore` for an interactive API page in Development only.
- Migrations live in DataAccess; always pass both `--project` and `--startup-project` (see Commands).
- Never run `dotnet ef database drop`, delete migrations that were already applied, or rewrite git history without asking first.

## Git
- Commit at the end of each approved phase (and before risky changes). Message format: `phase N: <what was built>`.
- Never push unless the user asks.
- Remote `origin` = https://github.com/hexagonpharm-byte/mobile-app (default branch `main`). Linked on 2026-12-15, when it was empty.
- The repo is **public**. The user chose this on 2026-12-15, so don't ask again. Because it is public, double-check every commit for secrets: anything pushed is visible to everyone.
- `git init` was done early, so Phase 3 step 1 only needs to check `.gitignore`.

## Connected services
- **Supabase project "hexagonpharm app"**, linked by the user on 2026-12-15:
  - Project ref `nouztavlcccjrtxgfnco`, region eu-west-2, Postgres 17.
  - API URL `https://nouztavlcccjrtxgfnco.supabase.co`.
  - Organization "hexagonpharm".
  - Empty when linked.
  - Reach it through the Supabase MCP tools with this project ID. Never touch the other project in the org, "pola hexagonpharm" (`ozkgbtpuejtwgeearjby`), which belongs to a different project.
- **Decided 2026-12-16 by the user: this Supabase project IS the app's backend** (replacing SQL Server + ASP.NET Core, which the user chose on 2026-12-15). Schema changes go through migrations, and each one is shown to the user before it is applied.
- **Keys:** never put the Supabase service-role key or the DB password in files or chat.

## Design system (`hexagon-design-system/`)

The user chose the Hexagon Pharm Design System as the app's design. It was exported on 2026-12-15 from their Claude artifact (slug `1803c2a4-712c-41e4-ac83-f00c50d14b1e`). It settles `docs/DECISIONS.md` #13 (designs, brand colors, logo). For #12, it gives a recommended answer: English + Arabic with true RTL. Still confirm #12 with the user in Phase 0. Open `hexagon-design-system/design-system.html` in a browser to see everything rendered.

How the pieces connect:
- `styles.css` only `@import`s `tokens/` (fonts, colors, typography, spacing, base). All values are CSS custom properties on `:root`. `tokens/colors.css` has raw scales (`--amber-*`, `--neutral-*`, family accents) and semantic aliases (`--text-*`, `--surface-*`, `--border-*`, `--accent`, `--action-primary`). Build from the aliases.
- Components exist twice. `components/**/*.jsx` are the original React primitives (inline styles; the reference for exact sizes and states). `components.css` is a plain-CSS `.hx-*` port written for this project, with two mobile additions: `.hx-app-bar` and `.hx-tab-bar`. Keep both in step if a component changes.
- `README.md` in that folder is the brand reference (voice, visual rules, product list). Read it before writing UI copy.
- `ui_kits/website/` does not run here, because `_ds_bundle.js` was not exported. Some other files were also left out: `.d.ts` / `.prompt.md` per component, `uploads/` (the brand handoff and the logo PDF) and `migration-map.json`. Re-read any of these from the artifact with the claude-artifacts tools (`list_files`, then `read_file` with `paths`; artifact paths start with `project/`).

In Flutter (Phase 8 sets the theme):
- Map the tokens to a Material 3 `ThemeData` in `lib/ui/core/`, with one Dart constants file mirroring `tokens/colors.css` and `tokens/spacing.css`.
- Flutter cannot use the `.woff2` files in `fonts/`. Bundle TTF/OTF versions of Manrope, Inter and IBM Plex Sans Arabic as assets.
- Use a 4-column mobile grid with 24px gutters.
- Radii: 10 for controls, 14 for cards, 20 for panels. Motion: 120–360ms ease-out.

Brand rules that are easy to break:
- Charcoal `#1A1813` and warm white `#FAF9F6` dominate. Bee Amber `#F29609` is an accent only, never a full-screen fill. Family colors are used only inside their family.
- The hexagon is the only decorative shape, with at most one large hexagon per view. No honeycomb patterns, gradients or textures.
- The logo is raster only, placed on white or warm white. Never typeset the wordmark, and never use the bee as an icon.
- Write copy in sentence case, with no emoji. Use only label-approved claims: no invented doses, ingredients, prices or clinical stats. Every bee-venom product carries an allergy / consult-your-doctor line.
- Still to confirm with the company:
  - The fonts are Google Fonts stand-ins.
  - The family colors are proposed.
  - Black Jaguar reads "Herba" on the box and "Hexa" on the sachet.
