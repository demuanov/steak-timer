# Reference Summary

This summary captures key implementation references from the provided design and wireframes.

## Product Flow

Home -> Select Profile/Thickness -> Select Doneness -> Ready -> Cook Side 1 -> Flip Alert -> Cook Side 2 -> Done -> Rest Timer -> Summary

## Inputs

- Bezel rotation: select thickness and doneness
- Top button: confirm and start
- Bottom button: back/reset
- Double pinch: flip confirmation (phase 2)
- Knock-knock launch: phase 2
- Haptics/shake gestures: phase 2

## Timing Rules

- Total cook time from lookup table by thickness x doneness
- Side split: Side 1 = 55%, Side 2 = 45%
- Rest time: thickness(cm) x 1.5 minutes, minimum 2 minutes

## Doneness Targets

- Rare: 52C / 125F
- Medium Rare: 57C / 135F
- Medium: 63C / 145F
- Well Done: 71C / 160F

## Default Profiles

- Thin: 2.0 cm
- Regular: 2.5 cm
- Thick: 4.0 cm

## Architecture Reference

- lib/config/steak_config.dart
- lib/models/steak_profile.dart
- lib/models/default_profiles.dart
- lib/models/doneness.dart
- lib/logic/cook_timer.dart
- lib/screens/*.dart
- lib/main.dart
