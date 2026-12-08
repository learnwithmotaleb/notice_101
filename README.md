# Notice 101

A single-screen notice board for students, built with Flutter.

- Unread notices stand out.
- Tapping a notice opens it in place and marks it read straight away.
- A failed save rolls back kindly: the notice becomes unread again and a snackbar offers Retry.

| Loading | Notices | Opened in place | Save failed (rollback) |
|---|---|---|---|
| ![](docs/screenshots/01_loading.png) | ![](docs/screenshots/02_notices.png) | ![](docs/screenshots/03_notice_opened.png) | ![](docs/screenshots/04_save_failed_rollback.png) |

| All caught up | Error (debug switch) | Error (offline) | Dark mode |
|---|---|---|---|
| ![](docs/screenshots/06_all_caught_up.png) | ![](docs/screenshots/07_error_state.png) | ![](docs/screenshots/07b_offline_error.png) | ![](docs/screenshots/08_dark_mode.png) |

| Bangla | Attachment chip | Debug switches |
|---|---|---|
| ![](docs/screenshots/09_bangla.png) | ![](docs/screenshots/10_attachment_chip.png) | ![](docs/screenshots/05_debug_switches.png) |

The screen recording (31 seconds) is at [docs/screen_recording.mp4](docs/screen_recording.mp4). All screenshots and the recording come from one phone: an Android emulator (1080 × 2400).

---

## How to run

Requirements: Flutter 3.47.4 (stable), Dart 3.13.

```bash
flutter pub get
flutter run                 # pick an iPhone, iOS simulator or Android device
```

Generated files (`*.g.dart`, `*.freezed.dart`) are committed, so the app runs without code generation. After you change a model or provider, regenerate them:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Checks:

```bash
flutter analyze             # No issues found
dart format --set-exit-if-changed lib test
flutter test                # 25 tests
```

## How to see each state

| State | How |
|---|---|
| **Loading** | Start the app. The mock GET waits 5 seconds and the skeleton cards stay on screen the whole time. |
| **Empty** | In [`notice_mock_server.dart`](lib/features/notices/data/mock/notice_mock_server.dart), find the block marked `EMPTY STATE`. Comment out `final all = records.values.toList();`, uncomment the line below it, then hot restart. |
| **Error** | Turn off Wi-Fi and mobile data (or use airplane mode), then start the app or tap **Retry**. You get "You're offline" with a Retry button. Turn the internet back on and tap **Retry**: the list loads. |
| **Error, no network change** | In debug builds, tap the bug icon, switch on **Fail the next load**, then tap **Reload from scratch**. |
| **Save failed (rollback)** | Bug icon → switch on **Fail the next save**, then open an unread notice. It turns unread again, the badge counts back up, and a snackbar offers **Retry**. |
| **All caught up** | Tap the **Unread** chip, then **Mark all read**. |

Each debug switch fails the next call **once**, then turns itself off. Nothing ever fails at random.

## What is built

**Must have**

- [x] Notices come through a repository from a mock API. A Dio `HttpClientAdapter` answers from a local JSON file after 5 seconds.
- [x] All / Unread filter chips, with an unread count badge.
- [x] Pull to refresh.
- [x] Optimistic mark-as-read when a notice is opened.
- [x] Optimistic **Mark all read**.
- [x] Both saves roll back if the mock save fails.
- [x] Double taps are ignored while a save is in flight.
- [x] A tapped notice expands in place. There is no detail screen.
- [x] Read state survives an app restart (`shared_preferences`).
- [x] Loading (skeleton), empty, all-caught-up and error states, with Retry.
- [x] Unread is obvious without relying on colour (see below).

**Bonus**

- [x] Category filter chips (Exams, Classes, General).
- [x] An attachment chip when a notice has a link.
- [ ] Swipe to mark read or unread with undo. Not built; see *What I cut*.

**Stack:**

- `flutter_riverpod` with `riverpod_annotation` (code generation)
- `go_router`, `dio`, `freezed`, `json_serializable`
- `easy_localization` (English and Bangla)
- `shared_preferences`, `url_launcher`

## Mock API

| Call | Returns | Delay |
|---|---|---|
| `GET /notices` | `200 { server_time, notices: [...] }` | 5 s |
| `GET /notices?filter=unread` | the same shape, unread notices only | 5 s |
| `POST /notices/{id}/read` | `200 { id, is_read: true }` | 0.5 s |
| `POST /notices/read-all` | `200 { updated: <count> }` | 0.5 s |

- The read flags live in memory inside the mock server, so after a successful POST the next GET returns the new state.
- Every change is also saved to local storage. On start, the saved flags take priority over the seed file.

**Mock data** ([`assets/mock/notices.json`](assets/mock/notices.json)):

- 12 fictional notices, each in English and Bangla.
- The first five are the ones from the brief, with the Bangla spacing fixed, because it had been split by the PDF.
- The brief gives `published_at` as a time of day, so each notice also has `days_ago`. The server turns the two into a real timestamp relative to `server_time`, so the list always reads "Today", "Yesterday" or "6 Dec" and never shows a time in the future.

## Key decisions

1. **Screens never import the data layer.**
   - The `NoticeRepository` interface and its provider live in `domain/`. The provider throws if nobody overrides it.
   - `main.dart` is the composition root: it overrides the provider with the real implementation from `data/`.
   - Controllers, screens and widgets import only `domain/` and `presentation/`.
   - Tests override the same provider with a fake.
2. **The controller is the single source of truth.**
   - One `@riverpod` `AsyncNotifier`, `NoticeBoardController`, owns the notices, filters, open cards, saves in flight and one-off events.
   - Widgets stay dumb: they render state and call methods. That made the tricky parts easy to unit-test without a UI.
3. **How optimistic updates roll back.**
   - The UI changes first, then the API is called.
   - On failure, the controller undoes *exactly what it changed*. **Mark all read** remembers which notices it flipped, so a notice read earlier never turns unread by mistake.
4. **Double-tap protection.**
   - A `pendingIds` set means a second tap during a save sends nothing.
   - **Mark all read** is disabled while it is saving.
5. **No raw errors.**
   - The repository turns every Dio failure into a domain `NoticeException`, either `offline` or not.
   - The UI shows friendly, translated text.
   - A failed pull to refresh keeps the list on screen and shows a snackbar instead of wiping the list.
6. **Failures as events.**
   - A failed save puts a `NoticeBoardEvent` with a fresh id into the state.
   - The screen listens for it and shows a snackbar.
   - The snackbar's **Retry** replays the same action.
7. **Unread without colour alone.** An unread card has four cues:
   - a **bold title**
   - a **"New" text label**
   - a filled dot, which is a shape
   - a thicker border

   Read cards use normal weight and fade to 62% opacity. Screen readers hear "Unread notice" or "Read notice".
8. **The Unread filter doesn't jump.**
   - A notice you open while the Unread filter is on stays visible (faded) until you change the filter or refresh, so the list doesn't move under your finger.
   - When nothing unread is left, you see "You're all caught up".
9. **Riverpod 3 details.**
   - Automatic retry is turned off (`retry: (_, _) => null`), so a failure shows the error state and waits for the user's Retry.
   - `AsyncLoading` and `AsyncError` keep the previous data, so the screen checks loading and error **before** data. A widget test covers this.
10. **Theme.**
    - Colours come from the brief's palette: `#0891B2` for unread and actions, `#E6F6FA` for tints, `#0F2530` for ink and the dark surface, and `#E5484D` for the badge and errors.
    - Light and dark themes both use `ColorScheme`.
    - Spacing and radius come from an `AppSpacing` `ThemeExtension` (`context.spacing.lg`). Widgets contain no colour literals.
11. **Localisation.**
    - Every visible string is in `assets/translations/en.json` and `bn.json`.
    - Numbers and dates follow the language. For example, the badge shows ৭ in Bangla, and times read "গতকাল, ৯:৪৫ AM".
    - The **বাং / EN** button switches language.
12. **Connectivity check.** The mock adapter looks up `example.com` before it answers. That way the brief's "turn off the internet" test produces a real offline error, even though the data is local.

## What I cut

- **Swipe to mark read/unread with undo** (a bonus). The API in the brief has no "mark unread" call, and finishing the core well came first.
- **A real backend and auth.** The brief asks for mock data only. There are no API keys.
- **Golden (screenshot) tests.** Behaviour is covered by unit and widget tests instead.
- **Pagination.** Twelve notices don't need it.

## With more time

- Swipe actions with undo, backed by a `POST /notices/{id}/unread` mock call.
- Offline-first caching: show the last list instantly, then refresh in the background.
- A retry queue for saves that failed offline, replayed when the connection returns.
- Golden tests for light, dark, English and Bangla.
- Integration tests with `patrol` or `integration_test` on a real device.
- Bundle a Bangla font (for example, Hind Siliguri) for identical rendering on every device.
- Group the list by day under sticky "Today" and "Yesterday" headers.

## Project structure

```
lib/
  main.dart                         composition root: plugs data/ into domain's provider
  app.dart                          MaterialApp.router with theme, dark theme and locale
  core/
    debug/debug_switches.dart       "fail next load / save once" switches
    router/app_router.dart          go_router (one route: the notices screen)
    theme/app_colors.dart           the brief's palette
    theme/app_spacing.dart          spacing and radius ThemeExtension
    theme/app_theme.dart            light and dark ThemeData
    theme/theme_mode_controller.dart light/dark toggle
  features/notices/
    domain/
      notice.dart                   Notice entity (freezed, no JSON)
      notice_category.dart          exams / classes / general
      notice_feed.dart              notices + server_time
      notice_exception.dart         NoticeLoadException(offline) / NoticeSaveException
      notice_repository.dart        repository interface + provider
    data/
      models/notice_dto.dart        JSON models (freezed + json_serializable) -> domain
      mock/notice_mock_server.dart  in-memory API logic + EMPTY STATE switch
      mock/notice_mock_adapter.dart Dio adapter: routes, delays, offline, debug failures
      mock/read_flags_store.dart    saves read flags with shared_preferences
      notice_repository_impl.dart   Dio calls -> domain models; errors -> NoticeException
      notice_data_module.dart       builds the Dio, adapter, server and store
    presentation/
      controllers/notice_board_state.dart      state, filters, events
      controllers/notice_board_controller.dart all behaviour (optimistic, rollback, guards)
      screens/notices_screen.dart              the one screen + snackbars
      widgets/                                 card, filter bar, badge, skeleton, messages, debug sheet
      utils/notice_formatters.dart             localised numbers and "Today, 9:45 AM"
assets/
  mock/notices.json                 12 notices (EN + BN)
  translations/en.json, bn.json
test/
  features/notices/data/            mock API through the real repository (9 tests)
  features/notices/presentation/    controller (11) and screen widget tests (5)
```

## AI usage log

I used Claude Code (Anthropic) while building this project. Every prompt I gave it is in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md), in order.

I reviewed and ran all the generated code. I can explain every file and decision listed above.
