# Build Guide — AppName (ASP.NET Core 10 API + SQL Server + Flutter Android)

This guide is for Claude Code. Follow it phase by phase. The user is not a developer:
explain, plan, wait for "go", build in small steps, prove it works, then stop at the GATE.

Every phase has the same shape:
- **Goal**: what exists at the end, in plain words.
- **You (Claude) do**: the work.
- **User does**: the few things only he can do (installs, accounts, secrets, real-phone tests, approvals).
- **Done when**: checks that must pass, with evidence shown.
- **GATE**: run the checks → run the `reviewer` subagent where marked → explain → update `docs/PROGRESS.md` → propose a commit → STOP and wait for "approved".

---

## Phase 0 — Kickoff: decisions before code

**Goal**: every open question about the company setup is answered and written down.

**You do**
1. Explain the whole plan in under 10 lines: backend first, then app, 13 phases, a check at the end of each one.
2. Interview the user using the questions in `docs/DECISIONS.md`, ONE question at a time, with your recommended answer for each.
3. Write his answers into `docs/DECISIONS.md`. Mark anything he must ask the company as `ASK COMPANY` and give him a short message he can send them, listing those questions.
4. Replace the placeholder `AppName` / `app_name` in `CLAUDE.md`, `.claude/rules/*.md`, and these docs with the real names. Use PascalCase for .NET (`AppName`) and snake_case for Flutter (`app_name`).

**Hard stops (do not continue past Phase 0 if any is true)**
- The company has NOT confirmed that using Claude Code on this project is allowed.
- There is no API documentation in `docs/api/` (you may do Phase 1 while waiting, nothing after).

**Done when**: all questions are answered or marked `ASK COMPANY`, and the hard stops are clear.

**GATE**.

---

## Phase 1 — Set up the Windows PC

**Goal**: every tool is installed and proven to work.

**You do**: check each tool by running its version command. For anything missing, give the user the official download link and simple install steps, then re-check. Do not install system software yourself without asking.

| Tool | Check command | Notes |
|---|---|---|
| Git | `git --version` | Git for Windows |
| .NET 10 SDK | `dotnet --list-sdks` | must show a 10.x SDK |
| EF Core tools | `dotnet ef --version` | install: `dotnet tool install --global dotnet-ef` |
| SQL Server | depends on DECISIONS | Developer or Express edition locally, OR the company dev server. Plus SQL Server Management Studio (SSMS) to view data |
| Visual Studio or VS Code | — | VS Code + C# Dev Kit + Flutter extensions is enough |
| Flutter SDK | `flutter --version` | |
| Android Studio | — | provides Android SDK + emulator; create one emulator (recent Pixel image) |
| Flutter doctor | `flutter doctor` | Android toolchain must be ✓; accept licenses with `flutter doctor --android-licenses` |
| Real Android phone | `flutter devices` | enable Developer options + USB debugging |

Also install the official Flutter/Dart plugin for Claude Code (the user runs these in a normal terminal, then restarts Claude Code):
```
claude plugin marketplace add flutter/agent-plugins
claude plugin install dart-flutter@dart-flutter
```

**Done when**: all checks pass, `flutter doctor` has no errors for Android, the emulator starts, and the phone shows in `flutter devices`.

**GATE** (no commit needed yet).

---

## Phase 2 — Understand the API documentation → `docs/SPEC.md`

**Goal**: one clear spec that both the backend and the app will follow.

**You do**
1. Read everything in `docs/api/`.
2. Fill `docs/SPEC.md` (template is in the file): entities and fields, every endpoint (method, path, auth, request, response, errors), business rules, and the list of app screens each endpoint serves.
3. Put every gap, contradiction, or unclear rule under **Open questions**. Do not guess.
4. Walk the user through the spec in plain language: "the app will let users do X, Y, Z".

**User does**: confirms the summary matches what the company wants; sends open questions to the company.

**Done when**: SPEC covers 100% of the API documentation, and the user agrees with it. Open questions may remain, but only ones that don't block Phases 3–4.

**GATE** (commit: `phase 2: spec from API documentation`).

---

## Phase 3 — Backend skeleton (N-Tier)

**Goal**: an empty but correctly structured backend that builds, runs, and shows an API test page.

**You do**
1. `git init` at the repo root, with a `.gitignore` covering .NET (`bin/`, `obj/`), Flutter/Android build outputs, `*.jks`, `key.properties`, `.env`, `*.user`.
2. In `backend/`: create the solution and projects:
   - `src/AppName.Api` (ASP.NET Core Web API, controllers: `dotnet new webapi --use-controllers`)
   - `src/AppName.Business` (class library)
   - `src/AppName.DataAccess` (class library)
   - `tests/AppName.Tests` (xUnit)
   - Add references exactly as in `.claude/rules/backend.md`. Target .NET 10 everywhere.
3. Add packages: EF Core 10 SQL Server provider (DataAccess), `Microsoft.EntityFrameworkCore.Design` (Api), `Scalar.AspNetCore` (Api, Development only).
4. Add a `GET /health` endpoint that returns OK.
5. Remove template sample code (WeatherForecast).

**Done when**: `dotnet build` and `dotnet test` pass; `dotnet run --project src/AppName.Api` starts; the user opens the Scalar page in a browser and calls `/health` successfully. Tell him the exact URL.

**GATE** (commit: `phase 3: backend skeleton`).

---

## Phase 4 — Database (Code First)

**Goal**: the database tables exist in SQL Server, created from C# classes.

**You do**
1. Explain Code First in two sentences: we write C# classes, EF Core creates and updates the tables through "migrations".
2. Create the entity classes from SPEC in DataAccess, the `AppDbContext`, and one `IEntityTypeConfiguration<T>` per entity (keys, required fields, lengths, relationships, indexes).
3. Connection string: give the user the exact `dotnet user-secrets` command to run himself (so passwords never appear in chat or files). For local Windows authentication there may be no password; still keep it in User Secrets.
4. Create the first migration (`InitialCreate`), show the user a plain summary of the tables it will create, and apply it after he says go.
5. Optional: seed data only if SPEC or DECISIONS asks for it.

**User does**: runs the user-secrets command; opens SSMS and confirms the tables exist.

**Done when**: migration applied, tables visible in SSMS, `dotnet build` passes.

**GATE** (commit: `phase 4: database code first`).

---

## Phase 5 — Business layer

**Goal**: all business rules from SPEC exist as services, with tests proving them.

**You do**
1. Repositories (interfaces + EF implementations) in DataAccess.
2. DTOs and services (interfaces + implementations) in Business. One service per feature area.
3. Validation and business rules exactly as in SPEC.
4. A unit test for every business rule (use an in-memory test double or mocks for repositories).
5. Register everything with dependency injection.

**Done when**: `dotnet test` passes, and you show the user the list "rule → test that proves it".

**GATE** with `reviewer` subagent (commit: `phase 5: business layer`).

---

## Phase 6 — API endpoints + login

**Goal**: every endpoint in SPEC works, and protected ones need a login.

**You do**
1. Login/registration as decided in DECISIONS (default: email + password, hashed passwords, JWT bearer tokens). JWT signing key in User Secrets: give the user the command to set it.
2. Thin controllers for every endpoint in SPEC: same paths, methods, request and response shapes, and status codes.
3. One consistent error format (ProblemDetails). No stack traces outside Development.
4. Scalar page supports sending the Bearer token, so the user can test protected endpoints.
5. CORS is not needed for a mobile app; do not open it wide.

**Done when**: build and tests pass; you give the user a click-by-click script to test in Scalar: log in, copy token, call 2–3 protected endpoints, try one without a token and see 401.

**GATE** (commit: `phase 6: API endpoints and auth`).

---

## Phase 7 — Backend verification (MANDATORY human review)

**Goal**: the backend is proven correct before any app work starts.

**You do**
1. Make a checklist from SPEC: every endpoint × (success, validation error, not found, unauthorized).
2. Add API/integration tests for the main flows where practical.
3. Run the `reviewer` subagent and fix everything it marks.
4. Write `docs/BACKEND_REVIEW.md`: what was built, how to run it, how to test it, known limits. This is for the company's technical reviewer.

**User does**: sends the repo (or a demo) and `docs/BACKEND_REVIEW.md` to the company reviewer named in DECISIONS, and brings back their feedback.

**Done when**: all checks pass, reviewer subagent says PASS, and the company reviewer's feedback is fixed or explicitly accepted.

**GATE** — do not start Flutter until the user confirms the company review is done (commit: `phase 7: backend verified`).

---

## Phase 8 — Flutter skeleton

**Goal**: an empty app with the right structure that talks to the backend on the emulator.

**You do**
1. `flutter create --org <company reverse domain> --platforms android app_name` inside `mobile/`.
2. Folder structure and state management from `.claude/rules/mobile.md` and DECISIONS.
3. Config: `API_BASE_URL` from `--dart-define`.
4. Android: debug-only network security config allowing cleartext to `10.0.2.2` (and the PC's LAN IP if testing on a phone); INTERNET permission in the main manifest; targetSdk ≥ 36.
5. `ApiClient` + a simple screen that calls `/health` and shows the result.
6. App name, package id, theme colors from DECISIONS. If the app needs Arabic, set up localization and right-to-left support now, not later.

**Done when**: `flutter analyze` and `flutter test` pass; the app runs on the emulator against the local API (`API_BASE_URL=http://10.0.2.2:<port>`) and shows "OK" from `/health`.

**GATE** (commit: `phase 8: flutter skeleton`).

---

## Phase 9 — App features (repeat per feature)

**Goal**: every screen in SPEC works against the real backend.

Order: login first, then features in the order the user chooses.

**Feature loop (one feature per loop, one session per feature if possible):**
1. Plan: show the screens, the endpoints used, and the states (loading, success, empty, error, offline). Wait for go.
2. Models (matching SPEC JSON exactly) → repository → view model → screen.
3. Tests: view model and repository unit tests; widget test for the main screen.
4. `flutter analyze` + `flutter test` pass.
5. User runs it on the emulator, then on the real phone. Give him a 3–6 step test script for this feature.
6. Commit: `phase 9: <feature>`.

**Done when**: every screen in SPEC is built and tested on the real phone, and each feature meets its criteria in `docs/ACCEPTANCE_CRITERIA.md` (sections 3–9), including the emulator run of its section 12 procedure.

**GATE** after login, and after every 2–3 features, with the `reviewer` subagent.

---

## Phase 10 — End-to-end test on a real phone

**Goal**: the whole app works like a real user would use it.

**You do**: write a test script covering every user journey in SPEC, including bad cases: wrong password, no internet (airplane mode), empty lists, expired token, rotating the screen, app sent to background and reopened.

**User does**: runs the script on the real phone (same Wi-Fi as the PC, API running with `--urls http://0.0.0.0:<port>` and a firewall rule) and reports failures with screenshots.

**Done when**: every step passes, and the full error-free run procedure in `docs/ACCEPTANCE_CRITERIA.md` section 12 passes on the real phone in English and Arabic (log check finds zero crash and exception lines).

**GATE** (commit: `phase 10: end-to-end tested`).

---

## Phase 11 — Hardening and security review (MANDATORY human review)

**Goal**: nothing embarrassing or dangerous reaches production.

**You do**: check and fix:
- No secrets in the repo (search the whole git history, not only current files).
- Passwords hashed; JWT validated (issuer, audience, lifetime, key); endpoints protected per SPEC.
- Input validation on every endpoint; no raw SQL built from user input.
- No stack traces or internal errors shown to users.
- App: token in secure storage; cleartext only in debug; friendly error messages; no debug banners or test data.
- Run the `reviewer` subagent; write `docs/SECURITY_CHECK.md` listing each item and its status.

**User does**: sends `docs/SECURITY_CHECK.md` to the company reviewer and brings back feedback.

**GATE** (commit: `phase 11: hardening`).

---

## Phase 12 — Release preparation

**Goal**: a signed Android build and a clear handoff for the server.

**Backend (depends on DECISIONS → hosting)**
- The API must run on a server phones can reach over **HTTPS**. Usually company IT does this.
- Write `docs/DEPLOYMENT.md`: how to publish the API (`dotnet publish -c Release`), required settings and secrets as environment variables (never files in git), how to apply migrations on the server database, and how to check `/health`.

**App (depends on DECISIONS → distribution)**
1. App icon, final app name, version (`version:` in pubspec).
2. Production `API_BASE_URL` (HTTPS).
3. Signing: the user creates the upload keystore himself with your instructions; `key.properties` and the `.jks` file stay out of git and get backed up somewhere safe. If this key is lost, app updates become very hard.
4. Build: `flutter build appbundle --release` (Google Play) or `flutter build apk --release` (direct install for a small pilot).
5. Distribution:
   - Public Google Play → use the company's **organization** developer account; target API 36+; privacy policy URL; Data safety form.
   - Employees only → private app through managed Google Play (company admin publishes it).
   - Small pilot → share the APK directly (no automatic updates).

**Done when**: the release build installs on the real phone and works against the production HTTPS API, and the release exit criteria in `docs/ACCEPTANCE_CRITERIA.md` section 13 are met and signed off.

**Final GATE**: write `docs/HANDOFF.md` (what exists, how to run, how to update, who owns what), commit `phase 12: release`.

---

## When something breaks (any phase)
1. Read the full error. Explain it to the user in one plain sentence.
2. Find the cause before changing code. Make one focused fix, then re-run the failing check.
3. After 2 failed fixes: stop, explain the situation and the options, and ask. Suggest `/clear` and a fresh session with a short summary if the conversation is going in circles.
4. Never "fix" an error by deleting tests, disabling checks, or catching and hiding exceptions.

## Changing scope
If the user or company asks for something not in SPEC: add it to SPEC first (with the user's OK), then build it through the normal loop.
