---
paths:
  - "mobile/**/*.dart"
  - "mobile/**/pubspec.yaml"
  - "mobile/**/android/**"
---

# Mobile rules (Flutter, Android only)

## Structure (follow Flutter's official app architecture guide: MVVM)
```
lib/
  config/        app config (API base URL from --dart-define, constants)
  data/
    models/      Dart classes matching the API DTOs in docs/SPEC.md (fromJson/toJson)
    services/    ApiClient: the ONLY place that makes HTTP calls
    repositories/ one per feature; screens never call ApiClient directly
  ui/
    <feature>/   screen widget + its view model (ChangeNotifier)
    core/        shared widgets, theme
  main.dart
```
- State management: the one chosen in `docs/DECISIONS.md` (default: provider + ChangeNotifier). Do not mix approaches.
- Add packages only when needed, and tell the user why. Prefer official/popular packages (check pub.dev scores).

## API and auth
- Base URL comes from `--dart-define=API_BASE_URL=...`; never hard-code it.
- Store the JWT in `flutter_secure_storage`, never in shared_preferences or plain files.
- One place attaches the token to requests. On 401, clear the token and send the user to login.
- Every API call handles: loading state, success, empty result, error (show a friendly message, not raw exceptions), and no internet.
- JSON field names match `docs/SPEC.md` exactly.

## Android
- Cleartext HTTP allowed ONLY in the debug build (network security config under `android/app/src/debug`), never in main/release.
- `android/app/src/main/AndroidManifest.xml` must include the INTERNET permission before any release build.
- targetSdk 36 or higher for Google Play.
- Never read, print, or commit `*.jks` or `key.properties`.

## Quality
- `flutter analyze` must show no errors before a step is done.
- Add widget tests for key screens (login, main list) and unit tests for view models and repositories.
- Test on a real Android phone before calling a feature finished, not only the emulator.
