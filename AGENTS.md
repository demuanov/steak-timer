# AGENTS.md — Steak Timer (Galaxy Watch)

Flutter + flutter-tizen app for Galaxy Watch that guides users through steak cooking.

## Architecture Overview

Single Riverpod `StateNotifier` (`AppFlowController` / `appFlowProvider`) owns **all** app state and drives both the timer and navigation. Screens never hold cooking state locally.

```
SteakConfig (lookup table) → DefaultSteakProfile (55/45 split logic)
         ↓
AppFlowController (StateNotifier) — one provider, one source of truth
         ↓
Screens subscribe via listenManual → Navigator.pushReplacementNamed
```

## State Machine

`CookStage` enum (in `lib/logic/cook_timer.dart`) is the spine of the app:

```
idle → cookingSide1 → flipAlert → cookingSide2 → done → resting → complete
```

Profile/doneness selection is only allowed in `idle` or `complete` stages (guarded by `_isConfigStage`). Never mutate those outside this guard.

## Navigation Pattern

Screens that need to react to stage transitions use `ConsumerStatefulWidget` + `ref.listenManual`:

```dart
_sub = ref.listenManual(appFlowProvider, (previous, next) {
  if (next.stage == CookStage.flipAlert)
    Navigator.pushReplacementNamed(context, '/flip');
});
```

- Use `ConsumerWidget` for display-only screens (no stage-driven navigation needed).
- Use `PopScope(canPop: false)` on all active cooking screens (`/cooking`, `/flip`, `/rest`) to prevent back navigation mid-cook.
- All routes are declared in `main.dart`. No arguments are passed via routes — screens read everything from `appFlowProvider`.

## Timing Data

All cook times live in `lib/config/steak_config.dart` as a `Map<double, Map<Doneness, Duration>>` keyed by `thicknessCm`:

- **Side split:** side 1 = 55%, side 2 = 45% of total (computed inside `DefaultSteakProfile`).
- **Rest time:** `thicknessCm × 1.5 min`, minimum 2 min (`SteakConfig.restDurationForThickness`).

To add a new profile: add an entry to `SteakConfig.totalCookTimes` and a `DefaultSteakProfile` to `defaultProfiles` in `lib/models/default_profiles.dart`. No other files need changing.

## Target Platform

**Galaxy Watch 4/5/6/7 → Wear OS (Android)** — use standard Flutter toolchain. No Tizen Studio or flutter-tizen CLI needed.

| Watch generation | OS | Toolchain |
|---|---|---|
| Watch 4, 5, 6, 7 | Wear OS | Standard Flutter + ADB ✅ |
| Watch 1–3, Active 1–2 | Tizen | flutter-tizen + Tizen Studio ❌ not targeted |

## Developer Workflows

**Toolchain:** Flutter SDK only (already installed). Uses `adb` (ships with Android SDK).

```bash
# One-time setup
zsh setup-wearos.sh             # installs deps, accepts licenses

# Connect Galaxy Watch over Wi-Fi (Settings → Developer options → IP)
adb connect <WATCH_IP>:5555
adb devices                     # verify watch appears

# Run
flutter run                     # debug, hot reload with r
flutter run --release           # release build

# Build & sideload APK
flutter build apk --release
adb install build/app/outputs/flutter-apk/app-release.apk
```

> ⚠️ Galaxy Watch connects via Wi-Fi only — USB is not supported. Both Mac and watch must be on the same network.

## Key Conventions

- **`CookTimerState`** in `lib/logic/cook_timer.dart` is currently unused — `AppFlowState` in `lib/logic/app_flow_controller.dart` is the real runtime state. Don't add logic to `CookTimerState`.
- `formatDuration` in `lib/logic/time_format.dart` is the single utility for MM:SS display — reuse it everywhere.
- Display labels (`Doneness.label`, `Doneness.targetTemp`) are extension methods on the enum in `lib/models/doneness.dart`.

## Phase 2 (Not Yet Implemented)

The following are planned but absent from the codebase — don't assume they exist:
- Bezel rotation input (`wearable_rotary` plugin)
- Haptic/vibration feedback (platform channel)
- Knock-knock launch / shake-to-dismiss gestures
- User-created custom profiles (persistence via shared_preferences or SQLite)

## Key Files

| File | Purpose |
|------|---------|
| `lib/logic/app_flow_controller.dart` | State machine, timer tick, all transitions |
| `lib/logic/cook_timer.dart` | `CookStage` enum definition |
| `lib/config/steak_config.dart` | All timing data and rest formula |
| `lib/models/default_profiles.dart` | Profile list + 55/45 split logic |
| `lib/main.dart` | Route table, Riverpod scope |
| `docs/steak-timer-design.md` | Full design doc including device setup |

