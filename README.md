# Challenge 1 – Group 5 IQ Test App

This folder contains our Group 5 solution for Challenge 1.  
We built an **IQ Test app in Flutter** with multiple screens, custom styling, and a responsive layout that works well on phone, tablet, and web-sized windows.

## Challenge summary

Our group was assigned:

- **Group 5: IQ Test App**

From the handout, the main expectations were:

- use Flutter in Android Studio
- build a multi-screen app with custom styling
- provide a `README.pdf` that explains configuration, run steps, and project structure
- upload the full project to a public GitHub repository
- submit a ZIP package to D2L

## What the app does

- Welcome screen with challenge overview and difficulty selection
- Three quiz levels:
  - Easy
  - Medium
  - Hard
- Mixed question categories:
  - Pattern
  - Logic
  - Math
  - Verbal
  - Spatial
- Quiz screen with:
  - progress bar
  - one question at a time
  - instant answer feedback
  - explanation for each answer
- Result screen with:
  - score
  - percentage
  - short feedback message
- Review screen that shows:
  - chosen answer
  - correct answer
  - explanation

## Tech stack

- [x] Flutter / Dart
- [ ] Kotlin / Jetpack Compose
- [ ] Kotlin / XML layouts
- [ ] Kotlin Multiplatform (KMP)
- [ ] React Native + Expo + TypeScript
- [ ] Lua + Solar2D

## Project structure

```text
challenge-1/
├── android/
├── ios/
├── lib/
│   └── main.dart
├── test/
│   └── widget_test.dart
├── web/
├── pubspec.yaml
└── README.md
```

The main quiz logic is in `lib/main.dart`.  
The smoke test is in `test/widget_test.dart`.

## How to run

### Android Studio

1. Open `challenges/challenge-1` in Android Studio.
2. Let Flutter and Dart plugins load.
3. Run `flutter pub get` if needed.
4. Choose a device or emulator.
5. Run the app.

### Command line

```bash
cd /Users/lmc/repos/mobile_programming/challenges/challenge-1
flutter pub get
flutter run
```

## Checks used during development

```bash
flutter analyze
flutter test
```

## Group roster

| Name | Role / contribution areas |
|------|---------------------------|
| Liang Mingchen | Flutter implementation, quiz flow, UI, docs |
| Teammate 2 | |
| Teammate 3 | |

## Submission items

- [x] Flutter source project
- [x] README in this folder
- [x] README.pdf with screenshots
- [x] Public GitHub link
- [ ] ZIP package for D2L upload

## GitHub

Public repository link:

`https://github.com/achenachena/challenge-1-group5-iq-test`

## Notes

- The app does **not** use a backend or database. Questions are stored in a local in-memory list.
- The layout was kept simple enough to explain during the Zoom demo, but polished enough to match the challenge grading categories.
- `home-desktop.png` and `home-mobile.png` were generated from the running app and can be used as submission screenshots.
- Before final upload, replace the teammate placeholders with the real group member names.
