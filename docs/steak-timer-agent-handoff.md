# Steak Timer Agent Handoff (MVP Phase 1)

Purpose: reusable delegation brief for future chats/agents.

## Scope Lock
- Build only Phase 1 MVP.
- Use Riverpod for state management.
- Bottom button behavior: back only before active cooking starts; disabled during cooking/rest timers.
- Explicitly exclude Phase 2: double pinch, knock-knock launch, haptics/sound, shake gesture, custom user profiles.

## Product Flow
Home -> Profile -> Doneness -> Ready -> Cooking Side 1 -> Flip Alert -> Cooking Side 2 -> Done -> Rest -> Summary

## Agent Work Packages

### Agent A - Toolchain and Bootstrap
- Validate Flutter + flutter-tizen + Tizen SDK availability.
- Ensure project metadata is complete (pubspec and required platform files).
- Add dependencies for MVP only.
- Output: project compiles and can start on emulator/device.
- Blocks: all other packages.

### Agent B - Domain and Timing Rules
- Finalize timing utilities and display mappings (doneness labels + target temps).
- Keep lookup-table timing as source of truth.
- Confirm side split 55/45 and rest formula max(thickness*1.5, 2 min).
- Output: deterministic utility API consumable by UI + tests.
- Depends on: Agent A.

### Agent C - App State + Timer Engine
- Implement Riverpod state for selections, stage, countdown, and summary snapshot.
- Expand timer/state machine with transitions:
  IDLE -> COOKING_SIDE_1 -> FLIP_ALERT -> COOKING_SIDE_2 -> DONE -> RESTING -> COMPLETE
- Implement stage intents: startCook, confirmFlip, acknowledgeDone, reset.
- Output: tested state engine with 1-second tick behavior.
- Depends on: Agent B.

### Agent D - Navigation + Input Behavior
- Wire routes for all screens and enforce back-navigation policy.
- Integrate top/bottom buttons and rotary handling with safe fallbacks for emulator.
- Output: flow navigation consistent with MVP constraints.
- Depends on: Agent C.

### Agent E - Screen Implementation (Wireframe Fidelity)
- Implement screens in sequence:
  home_screen, profile_screen, doneness_screen, ready_screen,
  cooking_screen, flip_screen, done_screen, rest_screen, summary_screen.
- Match visual hierarchy and information density from wireframes.
- Output: end-to-end UI flow connected to live state/timer.
- Depends on: Agents C and D.

### Agent F - QA and Validation
- Unit tests: timing math + state transitions.
- Widget tests: selection behavior + navigation rules.
- Run analyze/format and perform end-to-end manual run on emulator/device.
- Output: verification report and known gaps.
- Depends on: Agents C, D, E.

### Agent G - Docs and Handoff
- Update README with setup/run instructions and MVP boundaries.
- Keep explicit Phase 2 backlog list and acceptance checklist.
- Output: maintainable handoff docs for future iteration.
- Depends on: Agent F.

## File Ownership Guide
- Core domain: lib/config/steak_config.dart, lib/models/doneness.dart, lib/models/steak_profile.dart, lib/models/default_profiles.dart
- Timer/state: lib/logic/cook_timer.dart
- UI flow: lib/screens/*.dart
- App wiring: lib/main.dart
- Source references: docs/steak-timer-design.md, docs/reference-summary.md, docs/steak-timer-wireframes.html

## Done Criteria (MVP)
- All flow stages reachable in order with correct transitions.
- Countdown values match timing table and split logic.
- Back behavior matches agreed rule.
- App runs on flutter-tizen target and passes analyze/tests for implemented modules.
- README updated with exact setup/run steps and explicit Phase 2 exclusions.

## Session Resume Prompt
Use this in a future chat:
"Continue Steak Timer MVP from handoff memory /memories/repo/steak-timer-agent-handoff.md and execute next incomplete work package in dependency order."
