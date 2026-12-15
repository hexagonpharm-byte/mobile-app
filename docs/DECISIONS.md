# Decisions

Filled in during Phase 0. Claude asks these one at a time, with a recommended answer.
Status for each: ANSWERED, ASK COMPANY, or N/A.

| # | Question | Recommended default | Answer | Status |
|---|---|---|---|---|
| 1 | Has the company confirmed we may use Claude Code (AI) on this project? | Must be YES to continue | | |
| 2 | App name and package id (e.g. `com.company.appname`) | — | | |
| 3 | Is the company API documentation in `docs/api/`? | Must be YES before Phase 2 | | |
| 4 | Spec says "ASP.NET Core MVC". API only, or API + web pages (e.g. admin panel)? | API only (controllers, which use the MVC pattern) | | |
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
