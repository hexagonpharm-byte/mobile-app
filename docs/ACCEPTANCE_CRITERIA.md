# Acceptance Criteria — Hexagon Pharm mobile app (Android)

| | |
|---|---|
| Document owner | Hexagon Pharm (product owner), maintained by Claude Code |
| Version | 1.2 draft, 2026-12-16 (ordering, flat shipping, WhatsApp order alert) |
| Status | Draft: waiting for product-owner approval |
| Applies to | The Flutter Android app in `mobile/app_name/` and the API endpoints it uses |
| Based on | `docs/BUILD_GUIDE.md`, `.claude/rules/mobile.md`, `CLAUDE.md`, the screen design `design/mobile-app.html`, the brand rules in `hexagon-design-system/README.md` |

## 1. Purpose and how to use this document

The app is **accepted** only when every **Must** criterion below passes and the passing result has been recorded as evidence (section 13).

- Each criterion has an ID (`AC-<area>-<n>`), a priority, a check method and the phase where it is first checked.
- **Priority:**
  - **Must:** blocks release.
  - **Should:** fix before release unless the product owner accepts the risk in writing.
  - **Could:** nice to have.
- **How it is checked:**
  - **Auto:** a command or automated test.
  - **Manual:** a person follows a written test script on a phone.
  - **Review:** someone reads the code, a document or a screen.
- Criteria are written as *Given / When / Then* where behavior matters, and as plain checks where it doesn't.
- This document does not invent endpoints, fields or business rules. Anything about data comes from `docs/SPEC.md` once Phase 2 fills it in. Where SPEC is still empty, the criterion says "per SPEC".

## 2. Definition: "runs without any errors"

The app runs without errors when **all** of these are true, on every build that is checked:

| # | Condition | How measured |
|---|---|---|
| E1 | It builds with zero errors | `flutter build apk --debug` and `flutter build appbundle --release` exit with code 0 |
| E2 | Static analysis is clean | `flutter analyze` reports **0 errors and 0 warnings**. Infos are allowed only if listed and accepted in `docs/PROGRESS.md` |
| E3 | Every automated test passes | `flutter test` reports 0 failures, 0 skipped without a written reason |
| E4 | No crash | Zero `FATAL EXCEPTION` lines in `adb logcat` during the full end-to-end script (section 12) |
| E5 | No unhandled Dart exception | Zero `E/flutter` / `Unhandled Exception` lines in `adb logcat` or `flutter run` output during the full script |
| E6 | No framework error screen | No red or grey "error" screen and no `RenderFlex overflowed` stripes, in either language, at default and at 200% font size |
| E7 | No freeze | No "App isn't responding" dialog (ANR) during the full script |
| E8 | The user never sees raw technical errors | No stack traces, exception class names, HTTP codes or JSON shown on screen. Every failure shows a friendly message with a way to retry |
| E9 | The release build behaves like the debug build | The section 12 script passes on the **signed release** build installed on a real phone, against the production HTTPS API |

"Fixing" an error by deleting a test, disabling an analyzer rule, or catching and hiding an exception is **not** a pass (`docs/BUILD_GUIDE.md`, "When something breaks").

## 3. Build and code quality — `AC-Q`

| ID | Criterion | Priority | Check | Phase |
|---|---|---|---|---|
| AC-Q-1 | Conditions E1–E3 hold on a clean checkout after `flutter pub get` | Must | Auto | 8 onward, every step |
| AC-Q-2 | Folder structure matches `.claude/rules/mobile.md` (config / data/models / data/services / data/repositories / ui/<feature> / ui/core) | Must | Review | 8 |
| AC-Q-3 | `ApiClient` is the only class that makes HTTP calls. Screens never call it directly; they go through a repository and a view model | Must | Review (`reviewer` agent) | 9 |
| AC-Q-4 | One state-management approach is used everywhere (DECISIONS, default provider + ChangeNotifier) | Must | Review | 9 |
| AC-Q-5 | Unit tests cover every view model and repository, including their error and empty paths | Must | Auto | 9 |
| AC-Q-6 | Widget tests cover Home, Products list and Product detail in **both** English and Arabic | Must | Auto | 9 |
| AC-Q-7 | Every package added is named in the commit message with the reason, and has a pub.dev score of 120+ or is published by flutter.dev / dart.dev | Should | Review | 8–9 |
| AC-Q-8 | No `print()` calls, no commented-out code blocks and no TODOs without an owner in release code | Should | Auto (`grep`) | 11 |

## 4. Screens and behavior — `AC-F`

The reference for layout is `design/mobile-app.html`. Product data comes only from the API defined in SPEC, never from values typed into the app.

### 4.1 App start and navigation
| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-F-1 | **Given** a fresh install, **when** the user opens the app, **then** Home appears with no login step, unless SPEC requires login | Must | Manual |
| AC-F-2 | The bottom tab bar has Home, Products, Cart (with the item count) and Contact. The active tab is highlighted in Bee Amber. Tapping a tab opens its screen at the top | Must | Manual + widget test |
| AC-F-3 | The Android back button (and back gesture) returns to the previous screen. On Home it leaves the app; it never exits from a deeper screen | Must | Manual |
| AC-F-4 | Rotating the phone, or sending the app to the background and reopening it, keeps the current screen, the search text, the selected filter and the selected size | Must | Manual |

### 4.2 Home
| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-F-5 | Home shows the hero, a search entry, a "Featured" rail, the product families with live product counts, and the "coming soon" card | Must | Manual |
| AC-F-6 | Tapping a family opens Products already filtered to that family | Must | Widget test |
| AC-F-7 | Tapping the search entry opens Products with the keyboard open on the search field | Should | Manual |

### 4.3 Products list
| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-F-8 | Every available product from the API appears once, with photo, family, name, pack size (or form) and price | Must | Manual + widget test |
| AC-F-9 | A product with several sizes shows "from" + the lowest price. A coming-soon product shows the "Coming soon" badge instead of a price | Must | Widget test |
| AC-F-10 | **Given** the user types in search, **then** the list filters as they type, matching the name, family and uses **in both languages** (e.g. "iron" and "آيرون" both find Nano Bee Iron) | Must | Unit + widget test |
| AC-F-11 | **Given** no product matches, **then** an empty state with the search text and a "Clear search" button appears, never a blank screen | Must | Widget test |
| AC-F-12 | Family filter chips filter the list. "All" resets it. Only one chip is active at a time | Must | Widget test |

### 4.4 Product detail
| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-F-13 | The detail screen shows, in this order: photo, family, name in the current language, the name in the other language, form and pack size, price card, then the sections Composition, Uses, Dosage and Before-you-use (warnings) | Must | Manual |
| AC-F-14 | The price card shows the box price exactly as the API returns it, formatted `EGP 180` in English and `180 ج.م` in Arabic. No rounding, no currency conversion | Must | Unit test |
| AC-F-15 | **Given** a product with several sizes, **when** the user taps a size, **then** the price, the label and the photo change to that size | Must | Widget test |
| AC-F-16 | Composition lists every ingredient from the API, with its amount and role when the API provides them | Must | Widget test |
| AC-F-17 | The section chips (Composition / Uses / Dosage / Warnings) scroll to their section | Should | Manual |
| AC-F-18 | **Given** the API has no value for a section, **then** the app shows what the product owner decides in Q3 (section 14). It **never** shows the design file's "Missing" placeholder boxes | Must | Review + widget test |
| AC-F-19 | "Add to cart" adds one unit of the selected size to the cart, shows how many are now in the cart, and updates the Cart tab count straight away | Must | Widget test |
| AC-F-20 | Black Jaguar products use the dark jaguar theme. Every other family uses the standard light theme | Should | Manual |

### 4.5 Contact
| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-F-21 | Tapping the phone number opens the phone dialer with the number filled in. Tapping the email opens an email app. If no app can handle it, a friendly message appears instead of a crash | Must | Manual |
| AC-F-22 | Contact details match the company's approved details (currently the website footer) | Must | Review |

### 4.6 Cart and ordering (decided 2026-12-16, see `docs/DECISIONS.md`)

Business rules not yet decided are marked **per SPEC**. These are payment, shipping fee and areas, order statuses, stock limits and accounts. They must not be invented in code.

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-O-1 | The cart lists each product + size once, with photo, name, size or pack, unit price, quantity and line total | Must | Widget test |
| AC-O-2 | **Given** a cart line, **when** the user taps + or −, **then** the quantity and every total update immediately. − is disabled at 1. "Remove" deletes the line | Must | Unit + widget test |
| AC-O-3 | Totals are exact: line total = unit price × quantity, and products total = sum of line totals, calculated in whole piastres or as decimals, never as floating-point rounding errors. The server recalculates the total and its value is the one that counts | Must | Unit test (app and API) |
| AC-O-4 | The cart survives closing and reopening the app, and a phone restart | Must | Manual |
| AC-O-5 | An empty cart shows an empty state with a "Browse products" button. Checkout cannot be opened with an empty cart | Must | Widget test |
| AC-O-6 | Checkout asks for full name, mobile number, governorate/city and full address (notes optional), plus any extra fields SPEC requires. Each required field left empty shows "Required" next to it, and the order is not sent | Must | Widget test |
| AC-O-7 | The mobile number must be an Egyptian mobile number (11 digits starting with 010, 011, 012 or 015). Arabic-Indic digits are accepted and converted | Must | Unit test |
| AC-O-8 | Shipping is a flat **80 EGP** to every governorate. Cart, checkout and confirmation show products total + 80 = total, and the server uses the same rule | Must | Unit test (app and API) |
| AC-O-8b | Checkout offers exactly three payment methods: cash on delivery, Vodafone Cash, InstaPay. None is pre-selected, and the order cannot be confirmed until one is chosen ("Choose a payment method"). For Vodafone Cash and InstaPay the app shows the amount and the company number to transfer to, on checkout and on the confirmation screen. The app never collects card or wallet credentials | Must | Widget test + Review |
| AC-O-9 | **Given** a valid form, **when** the user taps "Confirm order", **then** the order is sent once, the button cannot be tapped again while sending, and a confirmation screen shows the order number and total. The cart is emptied only after the server accepts the order | Must | Widget test + Manual |
| AC-O-10 | **Given** no internet or a server error while confirming, **then** the cart and form are kept and a friendly message offers "Try again". No duplicate order is created when retrying (the request carries an idempotency key) | Must | Unit test + Manual |
| AC-O-11 | Prices are taken from the server at checkout. If a price changed since the product was added, the user sees the new total before confirming | Must | Unit test |
| AC-O-12 | Every confirmed order reaches Hexagon Pharm, with all items, quantities, totals and the customer's details, on the new admin page (Q8) and in the WhatsApp message (AC-O-14). Staff can see new orders on the admin page within 1 minute | Must | Manual (end-to-end) |
| AC-O-13 | Customer details are sent only over HTTPS, are never written to logs, and are kept only for order handling (privacy policy) | Must | Review |
| AC-O-14 | **Given** an order is accepted by the server, **then** within 1 minute the company WhatsApp number (01064103537) receives one message containing: order number, date and time, customer name, mobile, governorate/city, address, notes, each item (quantity × name and size = line total), products total, shipping 80 EGP, total, and payment method | Must | Manual (end-to-end) |
| AC-O-15 | The WhatsApp message is sent by the **server**, never by the app, so it cannot be edited or skipped by the customer. The WhatsApp access token lives only in server secrets (never in the app or in git) | Must | Review |
| AC-O-16 | If WhatsApp sending fails, the order is still saved and confirmed to the customer. The server retries, and failures show on the admin page so no order is missed | Must | Unit test + Manual |

## 5. Loading, empty, error and offline states — `AC-S`

Applies to **every** screen that loads data (`.claude/rules/mobile.md`, "API and auth").

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-S-1 | While data loads, a loading indicator or skeleton appears within 100 ms. The screen is never blank | Must | Widget test |
| AC-S-2 | **Given** airplane mode, **when** a screen loads, **then** a "No internet connection" message with a "Try again" button appears, and tapping it after reconnecting loads the data | Must | Manual + widget test |
| AC-S-3 | **Given** the API returns 5xx or does not answer within 15 s, **then** a friendly error with "Try again" appears (E8) | Must | Unit + widget test |
| AC-S-4 | **Given** the API returns an empty list, **then** an empty state explains it. It is never an error | Must | Widget test |
| AC-S-5 | A product photo that fails to load shows a neutral hexagon placeholder. The layout does not jump or break | Must | Widget test |
| AC-S-6 | Repeated taps on a button do not send duplicate requests or open a screen twice | Should | Manual |
| AC-S-7 | If SPEC adds login: on HTTP 401 the token is cleared and the user is sent to login with a short message | Must (conditional) | Unit test |

## 6. Product content and brand rules — `AC-C`

Hexagon Pharm sells health products, so content errors count as **critical defects**.

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-C-1 | Every price, dose, ingredient, amount and claim shown comes from the API. The app contains no hard-coded product facts | Must | Review |
| AC-C-2 | The data in the production database matches the approved product source (company-approved pack or leaflet text), checked product by product | Must | Review (product owner) |
| AC-C-3 | Every product containing bee products shows the allergy warning ("Not for people allergic to bee stings or bee products") | Must | Review + widget test |
| AC-C-4 | Every product detail shows "Food supplements do not replace medicine your doctor prescribed" | Must | Widget test |
| AC-C-5 | Arabic product text has been reviewed and approved by a qualified person at Hexagon Pharm (name and date recorded in section 13) | Must | Review |
| AC-C-6 | Copy uses sentence case with no emoji. The logo appears only as the raster image, on white or warm white. The bee is never used as an icon | Must | Review |
| AC-C-7 | Bee Amber is used only as an accent, never as a full-screen fill. There is at most one large hexagon per screen. Family colors appear only within their family | Should | Review |

## 7. Arabic and right-to-left — `AC-L`

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-L-1 | The app supports English and Arabic through Flutter localization (`flutter_localizations` + ARB files). No interface text is hard-coded in widgets | Must | Review |
| AC-L-2 | The app opens in the phone's language: Arabic if the phone is set to Arabic, otherwise English. An in-app switch overrides this, and the choice persists after restart | Must | Manual |
| AC-L-3 | In Arabic the whole layout is mirrored (right to left): lists, tab order, back arrow, padding, icons that show direction. Phone numbers, emails and Latin product names stay left to right | Must | Manual + widget test |
| AC-L-4 | Arabic text uses IBM Plex Sans Arabic (bundled as TTF/OTF) with no letter-spacing, so letters join correctly. No text is cut off and no box-shaped "missing glyph" characters appear | Must | Manual |
| AC-L-5 | Switching language updates every visible screen immediately, without restarting the app or losing the current screen | Should | Manual |

## 8. Design system conformance — `AC-D`

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-D-1 | Colors, spacing and radii come from one Dart constants file that mirrors `hexagon-design-system/tokens/colors.css` and `tokens/spacing.css`, mapped into a Material 3 `ThemeData` in `lib/ui/core/`. Screens contain no stray hex color values | Must | Review |
| AC-D-2 | Radii: 10 for controls, 14 for cards, 20 for panels. Motion: 120–360 ms with ease-out | Should | Review |
| AC-D-3 | Fonts Manrope (headings), Inter (body) and IBM Plex Sans Arabic are bundled as assets. The app never downloads fonts at runtime | Must | Review |
| AC-D-4 | Side by side, each screen matches its design in `design/mobile-app.html` (layout, order, colors, type), with only approved differences | Should | Review (product owner) |

## 9. Accessibility — `AC-A`

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-A-1 | Every tappable element is at least 48 × 48 dp | Must | Auto (`androidTapTargetGuideline` in widget tests) |
| AC-A-2 | Text contrast is at least 4.5:1 (3:1 for large text) | Must | Auto (`textContrastGuideline`) |
| AC-A-3 | Every image and icon-only button has a TalkBack label in both languages | Must | Auto (`labeledTapTargetGuideline`) + Manual with TalkBack |
| AC-A-4 | At the system font size of 200%, no screen overflows or cuts off its text (E6) | Must | Manual + widget test |
| AC-A-5 | TalkBack reads each screen in a sensible order, and the price is read together with its label | Should | Manual |

## 10. Performance and stability — `AC-P`

Measured on the reference phone chosen in Q4, with a **release** build.

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-P-1 | Cold start to an interactive Home takes under 3 s on Wi-Fi | Should | Manual (stopwatch, 3 runs, median) |
| AC-P-2 | The products list scrolls smoothly: no visible stutter, and no frame over 16 ms in Flutter DevTools in profile mode on a normal scroll | Should | Manual |
| AC-P-3 | Product photos are cached. A second visit to a screen shows its photos without downloading them again | Should | Manual |
| AC-P-4 | Thirty minutes of free use (the section 12 script repeated) produces no crash, no ANR, and no memory growth over 50 MB | Must | Manual |
| AC-P-5 | The release app bundle is under 40 MB | Could | Auto |

## 11. Security, privacy and Android release — `AC-R`

| ID | Criterion | Priority | Check |
|---|---|---|---|
| AC-R-1 | The API base URL comes only from `--dart-define=API_BASE_URL`. The release build uses an **HTTPS** URL | Must | Review |
| AC-R-2 | Cleartext HTTP is allowed only in the debug network security config (`android/app/src/debug`), never in main or release | Must | Review |
| AC-R-3 | `android/app/src/main/AndroidManifest.xml` declares the `INTERNET` permission | Must | Review |
| AC-R-4 | `targetSdk` is 36 or higher. `minSdk` follows Q4 | Must | Review |
| AC-R-5 | If SPEC adds login: the token is stored only in `flutter_secure_storage` | Must (conditional) | Review |
| AC-R-6 | No secrets, keystores (`*.jks`) or `key.properties` anywhere in git history (the repo is public) | Must | Auto (history scan, Phase 11) |
| AC-R-7 | The release build shows no debug banner, no test data, and logs nothing about users | Must | Manual + Review |
| AC-R-8 | The release AAB is signed with the company upload key, `version:` is raised for every release, and the app name and icon are final | Must | Review |
| AC-R-9 | Requests only the permissions it uses (INTERNET only, unless SPEC adds features that need more) | Must | Review |
| AC-R-10 | Google Play: privacy policy URL and Data safety form completed under the company organization account (if distributed on Play) | Must (conditional) | Review |

## 12. Error-free run procedure (smoke + end-to-end)

Run this on the emulator for every feature (Phase 9), and in full on a real phone for Phases 10 and 12. Every step must pass, and the log check at the end must find nothing.

**Automated checks** (from `mobile/app_name/`). Each must exit 0:
```powershell
flutter pub get
```
```powershell
flutter analyze
```
```powershell
flutter test
```
```powershell
flutter build appbundle --release --dart-define=API_BASE_URL=<https url>
```

**Start a clean log before the manual run:**
```powershell
adb logcat -c
```

**Manual script** (repeat in English, then in Arabic):
1. Install fresh and open the app. Home appears (AC-F-1, AC-F-5).
2. Tap each family card and check the filtered list (AC-F-6).
3. Products: scroll to the end, search "iron", search "آيرون", search "xyz" to see the empty state, then clear (AC-F-8 to AC-F-12).
4. Open three products: one with a single size, Nanobee ON Spray (switch both sizes), and Black Jaguar (AC-F-13 to AC-F-20).
5. Use the section chips, rotate the phone, send the app to the background and reopen it (AC-F-4).
6. Contact: tap the phone number and the email (AC-F-21).
6b. Order: add two products (one with two sizes), change quantities, remove one, then check the totals by hand. Open checkout. Try to confirm with empty fields and with the phone `123`, then confirm with valid details. Check that the order arrives at Hexagon Pharm with the same items and total (AC-O-1 to AC-O-12). Repeat the confirm step in airplane mode and check that no duplicate order arrives (AC-O-10).
7. Turn on airplane mode, pull to refresh or reopen a list, check the offline message, turn airplane mode off, tap "Try again" (AC-S-2).
8. Set the system font to the largest size and revisit Home, Products and a detail screen (AC-A-4).
9. Switch language in the app, then restart the app and check that the choice was kept (AC-L-2, AC-L-5).

**Log check after the run.** Both commands must print nothing (E4, E5):
```powershell
adb logcat -d | Select-String "FATAL EXCEPTION"
```
```powershell
adb logcat -d | Select-String "E/flutter|Unhandled Exception|RenderFlex overflowed"
```

## 13. Defects, exit criteria and sign-off

**Severity:**
| Level | Meaning | Examples |
|---|---|---|
| Critical | Crash, data loss, security hole, or wrong health information | Wrong dose or price, missing allergy warning, crash on open |
| High | A main journey is blocked or E1–E9 fails | Search broken, no offline message, red error screen |
| Medium | Works, but wrong or confusing | RTL misalignment, text cut off at 200% |
| Low | Cosmetic | Spacing off by a few pixels |

**Release exit criteria:**
- 0 open Critical or High defects.
- Every Must criterion passes.
- Every open Should criterion has a written acceptance by the product owner.
- E1–E9 pass on the signed release build on a real phone.

**Evidence and sign-off.** Fill this in at Phases 10, 11 and 12:
| Item | Result | Evidence (command output, screenshot or recording) | Checked by | Date |
|---|---|---|---|---|
| E1–E3 automated checks | | | | |
| Section 12 script, English, real phone | | | | |
| Section 12 script, Arabic, real phone | | | | |
| Log check: zero crash and zero exception lines | | | | |
| AC-C-2 product data verified against approved source | | | | |
| AC-C-5 Arabic text approved | | | | |
| `docs/SECURITY_CHECK.md` reviewed by the company | | | | |
| Product owner acceptance | | | | |

## 14. Open questions (block final acceptance)

| # | Question | Affects |
|---|---|---|
| Q1 | ~~Catalog or ordering?~~ **Answered 2026-12-16:** ordering with a cart, total and confirmation (section 4.6) | AC-F-19, AC-O |
| Q8 | ~~Where do app orders arrive?~~ **Answered 2026-12-16:** a new order system (ASP.NET Core + SQL Server) with its own admin page, plus the WhatsApp message. Still open: admin page logins and order statuses | AC-O-12, backend scope |
| Q9 | ~~Payment and shipping?~~ **Answered 2026-12-16:** cash on delivery, Vodafone Cash, InstaPay; flat 80 EGP shipping. Still open: must the customer send a transfer reference or screenshot? | AC-O-8, AC-O-8b |
| Q11 | ~~WhatsApp number?~~ **Answered 2026-12-16: 01064103537** (also for Vodafone Cash and InstaPay). Still open: which sending method (see `docs/DECISIONS.md`) | AC-O-14 |
| Q10 | Do customers need an account, or do they order as guests? Do they see their past orders and order status? | AC-O, AC-S-7 |
| Q2 | Is there a login, and who logs in (customers, pharmacies, sales reps)? | AC-F-1, AC-S-7, AC-R-5 |
| Q3 | When a product has no dosage, pack size or warning in the API: hide the section, or show "See the pack leaflet"? | AC-F-18 |
| Q4 | Which reference phone, and which oldest Android version must be supported (`minSdk`)? | AC-P, AC-R-4 |
| Q5 | ~~Which prices are correct?~~ **Answered 2026-12-16:** the website prices, except Nasal Spray, which is 100. See `docs/DECISIONS.md`, Notes from the user | AC-C-2 |
| Q6 | Who at Hexagon Pharm approves the Arabic medical text? | AC-C-5 |
| Q7 | Distribution: public Google Play, employees only, or direct APK pilot? | AC-R-10 |
