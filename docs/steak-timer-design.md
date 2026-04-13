# 🥩 Steak Timer — Galaxy Watch App
## Design & Architecture Document

---

## 1. Prerequisites & Setup

### 1.1 Required Tools

To build and run this app you will need the following installed on your development machine:

- **Flutter SDK** (stable channel) — standard Flutter installation
- **Tizen SDK** — available from the Samsung Developer portal
- **flutter-tizen CLI** — cloned from [github.com/flutter-tizen/flutter-tizen](https://github.com/flutter-tizen/flutter-tizen), this replaces the standard `flutter` command
- **VS Code** with the **Dart extension** (note: the Flutter extension does NOT support Tizen devices — use CLI for all device commands)

### 1.2 Tizen SDK Package Manager

After installing the Tizen SDK, open Package Manager and install the following packages:

- Wearable 2.3.1 or higher
- Samsung Certificate Extension
- Samsung Wearable Extension
- Emulator images (optional, for running without a physical watch)

### 1.3 Samsung Developer Account & Certificate

Apps must be signed before they can be installed on a Galaxy Watch, even for development purposes. You will need a Samsung Developer account (free at developer.samsung.com) to create a certificate.

Once logged in, open Certificate Manager in Tizen Studio and choose **Create Samsung Certificate** (not Tizen Certificate). During this process you will register your watch's DUID — the device will need to be connected for this step. You can register up to 50 devices on a single certificate.

> ⚠️ If you upgrade the Tizen OS on your watch, you may need to re-register the device and regenerate the distributor certificate.

---

### 1.4 Enabling Developer Mode on Galaxy Watch

This is a one-time step required to allow installation of apps outside the Galaxy Store.

**Step 1 — Enable Developer Options:**

On your Galaxy Watch, navigate to:
```
Settings → Galaxy Watch Info → About Device
```
Tap **Software Version** five times in quick succession. A confirmation popup will appear confirming that Developer Options has been enabled. You will now find **Developer Options** in the main Settings list.

**Step 2 — Enable Debugging:**

Inside Developer Options, turn on **Debugging mode**. Reboot the watch when prompted.

**Step 3 — Connect via Wi-Fi:**

Galaxy Watch connects to your development machine over Wi-Fi (not USB). Both your PC and the watch must be on the same Wi-Fi network.

On the watch, go to Settings → Connections → Wi-Fi and connect to your network. Note the IP address assigned to the watch (visible in the Wi-Fi details screen).

**Step 4 — Connect via SDB:**

On your development machine, run:
```bash
sdb connect <WATCH_IP_ADDRESS>
# e.g. sdb connect 192.168.1.42
```

Verify the connection:
```bash
sdb devices
# Should show your watch listed as a connected device
```

**Step 5 — Verify with flutter-tizen:**
```bash
flutter-tizen doctor
flutter-tizen devices
```

---

### 1.5 Running the App

```bash
# Create project
flutter-tizen create steak_timer
cd steak_timer

# Run on connected watch (debug mode)
flutter-tizen run

# Run release build
flutter-tizen run --release

# Install a pre-built .tpk package
sdb install path/to/app.tpk
```

Hot reload is fully supported — after launching with `flutter-tizen run`, press `r` in the terminal to reload changes without restarting.

---

## 2. Overview

A Galaxy Watch app that guides the user through cooking a perfect steak.  
Built with **flutter-tizen** targeting Tizen OS.

---

## 3. User Flow

```
Home → Select Profile → Select Doneness → Ready → 
Cook Side 1 → FLIP Alert → Cook Side 2 → DONE → Rest Timer → Summary
```

---

## 3. Screen Summary

| Screen | Primary Input | Action |
|---|---|---|
| Home | Knock-knock gesture | Launch app |
| Select Profile | Bezel rotation | Choose Thin / Regular / Thick (or custom cm) |
| Select Doneness | Bezel rotation | Choose Rare → Well Done |
| Ready | Top button | Start cooking |
| Cooking Side 1 | — | Countdown with progress ring |
| Flip Alert | Double pinch / top button | Confirm flip |
| Cooking Side 2 | — | Countdown with progress ring |
| Done | Shake / top button | Dismiss, start rest timer |
| Rest Timer | — | Countdown |
| Summary | Swipe | View cook log |

---

## 4. Input Model

| Input | Mechanism | Status |
|---|---|---|
| Bezel rotation | `wearable_rotary` plugin | ✅ Supported |
| Side buttons (top/bottom) | Standard Flutter | ✅ Supported |
| Double pinch gesture | Custom C++ platform channel | ⚠️ Phase 2 |
| Knock-knock launch | Custom platform channel | ⚠️ Phase 2 |
| Vibration / haptic | Custom C++ platform channel | ⚠️ Phase 2 |
| Shake to dismiss | Custom platform channel | ⚠️ Phase 2 |

---

## 5. Steak Profiles

### Named Profiles (shown in UI)

| Name | Thickness |
|---|---|
| Thin | 2.0 cm |
| Regular | 2.5 cm |
| Thick | 4.0 cm |

Custom cm input available as secondary option on the profile screen.

### Profile Interface (Strategy Pattern)

```dart
abstract class SteakProfile {
  String get name;
  double get thicknessCm;
  Duration sideOneDuration(Doneness doneness);
  Duration sideTwoDuration(Doneness doneness);
}
```

Each profile owns the **55/45 split** between side 1 and side 2 internally.  
User-created profiles will implement the same interface in Phase 2.

---

## 6. Doneness Levels

| Doneness | Core Temp |
|---|---|
| Rare | 52°C / 125°F |
| Medium Rare | 57°C / 135°F |
| Medium | 63°C / 145°F |
| Well Done | 71°C / 160°F |

```dart
enum Doneness { rare, mediumRare, medium, wellDone }
```

---

## 7. Timing Table (total time, both sides)

| Thickness | Rare | Med Rare | Medium | Well Done |
|---|---|---|---|---|
| 2.0 cm (Thin) | 3:30 | 4:15 | 5:00 | 6:30 |
| 2.5 cm (Regular) | 5:00 | 6:00 | 7:00 | 9:00 |
| 4.0 cm (Thick) | 14:00 | 17:00 | 20:00 | 26:00 |

**Split rule:** Side 1 = 55% of total, Side 2 = 45% of total.  
**Rest time:** `thickness × 1.5 minutes`, minimum 2 minutes.

---

## 8. Architecture

```
lib/
├── config/
│   └── steak_config.dart       # Static default profiles & timing table
├── models/
│   ├── steak_profile.dart      # Abstract SteakProfile interface
│   ├── default_profiles.dart   # Thin, Regular, Thick implementations
│   └── doneness.dart           # Doneness enum
├── logic/
│   └── cook_timer.dart         # Timer logic, state machine
├── screens/
│   ├── home_screen.dart
│   ├── profile_screen.dart
│   ├── doneness_screen.dart
│   ├── ready_screen.dart
│   ├── cooking_screen.dart
│   ├── flip_screen.dart
│   ├── done_screen.dart
│   ├── rest_screen.dart
│   └── summary_screen.dart
└── main.dart
```

---

## 9. Cook Timer State Machine

```
IDLE → COOKING_SIDE_1 → FLIP_ALERT → COOKING_SIDE_2 → DONE → RESTING → COMPLETE
```

Each state transition triggers:
- Screen change
- Vibration alert (Phase 2)
- Sound alert (Phase 2)

---

## 10. Phase 2 — User Profiles

User-created profiles will:
- Implement the same `SteakProfile` interface
- Be persisted locally (shared preferences or SQLite)
- Override timing per doneness level
- Be selectable from the profile screen alongside defaults

---

## 11. Key Design Decisions

| Decision | Choice | Reason |
|---|---|---|
| Timing data | Lookup table (not formula) | Predictable, easy to tune |
| Profile architecture | Strategy pattern | Same behavior, different data; extensible |
| Named sizes | Thin / Regular / Thick + custom | Fast selection on small screen |
| Side split | 55/45 inside each profile | Flexible for future custom profiles |
| Platform | flutter-tizen | Shared Dart codebase, Tizen native access |
