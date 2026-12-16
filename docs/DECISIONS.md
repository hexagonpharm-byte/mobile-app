# Decisions

Filled in during Phase 0. Claude asks these one at a time, with a recommended answer.
Status for each: ANSWERED, ASK COMPANY, or N/A.

| # | Question | Recommended default | Answer | Status |
|---|---|---|---|---|
| 1 | Has the company confirmed we may use Claude Code (AI) on this project? | Must be YES to continue | YES, approved (user, 2026-12-16) | Answered |
| 2 | App name and package id (e.g. `com.company.appname`) | — | Name "Hexagon Pharm", package id `com.hexagonpharm.app` (user, 2026-12-16). The package id cannot change after publishing | Answered |
| 3 | Is the company API documentation in `docs/api/`? | Must be YES before Phase 2 | An existing document exists (user, 2026-12-16). Not yet in `docs/api/`: the folder has only its README | Waiting for files |
| 4 | Spec says "ASP.NET Core MVC". API only, or API + web pages (e.g. admin panel)? | API only (controllers, which use the MVC pattern) | API + an admin page where staff see and update app orders (user chose this 2026-12-16 with "Option 1"; see Notes) | Answered |
| 5 | Who will use the app? Public users / company employees only / small pilot | — | | |
| 6 | How will the app be distributed? Google Play (org account) / managed Google Play private app / direct APK | Follows #5 | | |
| 7 | Where will the API run in production, and who sets up HTTPS? | Company IT server or cloud, HTTPS required | | |
| 8 | Login method? Email + password / company login (SSO) / none. User roles? | Email + password with JWT; roles only if the API docs define them | | |
| 9 | SQL Server for development: local on this PC, or a company dev server? | Local SQL Server Developer/Express edition | | |
| 10 | Who reviews the code (name/role), and when? | Company developer, at minimum after Phase 7 and Phase 11 | | |
| 11 | Flutter state management the company prefers? | provider + ChangeNotifier (Flutter's official guide) | | |
| 12 | App language(s)? Arabic needs right-to-left layout | Ask; set up in Phase 8 if needed | | |
| 13 | Designs, brand colors, logo? (Figma, screenshots) | Simple Material 3 theme if none | | |
| 14 | Where does the code live? (company GitHub/GitLab, or local only for now) Push rules? | Local git now; push only when the user asks | | |
| 15 | Deadline or milestones? | — | | |

## Notes from the company
<!-- Paste answers the company sends back here, with dates. -->

## Notes from the user
- 2026-12-15: The code lives on GitHub at `hexagonpharm-byte/mobile-app`. The user chose to keep the repo **public**. This is input for #14.
- 2026-12-15: The user decided the stack stays exactly as planned: SQL Server + ASP.NET Core. #9 still needs local vs company dev server. The Supabase project "hexagonpharm app" (ref `nouztavlcccjrtxgfnco`) exists, but it is not used by this app.
- 2026-12-15: The design is the Hexagon Pharm Design System in `hexagon-design-system/`. This is input for #13 and, for English and Arabic RTL, #12.
- 2026-12-16: The user confirmed product data. It overrides the website and goes into the database seed in Phase 4. Prices are per box, in EGP:

  | Product | Price | Pack | Dose |
  |---|---|---|---|
  | Nano Gutis | 140 | 20 chewable tablets | (website) 1–4 tablets daily |
  | Nanobee Nasal Spray | 100 | 30 ml | (website) once or twice daily |
  | Nano Chest syrup | 65 | 100 ml | 5 ml three times a day |
  | Nanolase syrup | 70 | 100 ml | (website) 5 ml once daily |
  | Nano Bacillus Drops | 85 | 10 ml | 5 drops once a day |
  | Nano Bacillus Plus | 130 | 20 tablets | 1 tablet twice a day |
  | NanoBee Free ointment | (website) 250 | 20 g | (website) |
  | Nanobee Enteric Coated Tablets | (website) 320 | 20 tablets | (website) 1 tablet daily |
  | Hexa Black Jaguar | 300 per box | 10 sachets × 15 g | (website) 1 sachet every morning |

  Ingredient amounts are known only for Nano Bee Iron and Nanolase. Every other product needs the pack leaflet for amounts.
- 2026-12-16: **The app takes orders.** The user wants customers to order from the app exactly like on the website:
  - add products to a cart;
  - see the order total;
  - confirm the order.

  The order then reaches the company, which confirms it with the customer and ships it. This answers acceptance Q1 and adds ordering to the scope.

  Still open:
  - Payment methods.
  - Whether customers need an account.
  - Order statuses.
- 2026-12-16: **App orders go to a new order system (user chose "Option 1").** Orders are saved by the ASP.NET Core API in SQL Server. Staff see them on a new admin page, and each order also triggers the WhatsApp message. The app's orders are separate from the website (WooCommerce) shop orders, so prices are kept in the app's system too. The admin page's look, its logins and the order statuses are still to be specified in SPEC.
- 2026-12-16: **Backend changed to Supabase.** The user chose to use the Supabase project "hexagonpharm app" (`nouztavlcccjrtxgfnco`) as the app's server, instead of ASP.NET Core + SQL Server. This replaces the 2026-12-15 decision. It also changes how "Option 1" (orders) is built: orders are stored in Supabase, the admin page reads them from there, and a Supabase Edge Function sends the WhatsApp message. Next: rewrite Phases 3–7 of `docs/BUILD_GUIDE.md` for Supabase, and check the existing API document (#3) against this choice.
- 2026-12-16: **Shipping is a flat 80 EGP to every governorate.** Order total = products total + 80.
- 2026-12-16: **Payment methods:**
  - cash on delivery;
  - Vodafone Cash to the company WhatsApp number;
  - InstaPay to the same number.

  Transfers are checked by staff before shipping, so there is no in-app card payment. Still open: whether the customer must send a transfer reference or screenshot, and how long an unpaid transfer order stays open.
- 2026-12-16: **WhatsApp alert for every order.** As soon as an order is confirmed in the app, the company gets a WhatsApp message with the full order. **Company WhatsApp number: 01064103537** (confirmed by the user 2026-12-16). The same number receives Vodafone Cash and InstaPay transfers. The sending method is still open:
  - WhatsApp Business Platform (Meta Cloud API) from the server, automatic;
  - a WhatsApp gateway service;
  - or opening WhatsApp on the customer's phone with the message filled in, which is not automatic.
- 2026-12-16: **Android builds run in the cloud with GitHub Actions** (user chose option 1). The user downloads the APK and installs it on a phone; no Flutter or Android Studio setup on the Windows PC for now.
- 2026-12-16: **Customers order as guests** (user chose option 1). No sign-up in the first version; accounts may be added later. Answers acceptance Q10.
- 2026-12-16: **Missing product data** (dose, warnings, ...) shows "See the leaflet inside the pack" (user chose option 1). Answers acceptance Q3.
