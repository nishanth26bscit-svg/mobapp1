# PowerPlan

> **Domain:** Disaster Management  
> **Topic:** Power Outage Preparation  
> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0` — [GitHub Releases](https://github.com/nishanth26bscit-svg/mobapp1/releases)  
> **Status:** Prototype / Active Development

---

## Description

**PowerPlan** is a comprehensive, offline-first disaster management and power outage preparedness mobile application built with Flutter and Material 3. Designed for households, families, caregivers, and individuals living in areas prone to blackouts, severe storms, heatwaves, cold snaps, and cyclones, PowerPlan turns complex emergency readiness into clear, actionable steps before, during, and after a power outage.

From the **PowerPlan Dashboard**, users can track their overall preparedness through a live **Readiness Ring**, check their 26-item **Emergency Kit**, manage personal checklists, and jump into any module using the **Hero Search Bar** and **Quick-Search Tags**. A full-text **Topic Explorer** indexes guides, kits, tasks, contacts, notes, records, and FAQs in one place so critical information is always seconds away—even without an internet connection.

PowerPlan covers every stage of an outage: **Power Outage Info** (types, causes, and grid glossary), **Preparation Guide** (4-phase checkable timeline), **Food Safety** (4/24/48-hour rules, elapsed outage timer, and Keep vs. Discard table), **Water Preparation** (household storage calculator and purification/storage guides), **First Aid Guide**, **Electrical Safety** (Do/Don't rules, surge protection, downed lines, and generator safety), **Children's Safety**, **Elderly Care**, **Medical Equipment** readiness logs, **Mobile Charging** comparisons, **Backup Power** Wh/Watt runtime estimation, **During Power Outage** immediate response, **Night-Time Safety**, **Weather Preparation**, **Emergency Contacts** (with pin, copy, and `tel:` dial), **Power Restoration**, **My Checklist**, **Save Information** (bookmarks, custom notes, JSON backup), **My Record** journal, **Safety Quiz**, and a 16-Q&A **FAQ** accordion.

---

## Outcome

- **User Impact:** Centralizes 25 preparedness, safety, and recovery modules into a single offline-ready app for households, children, elderly, and medical-device users.
- **Functional Deliverable:** Flutter Material 3 application with interactive calculators, checkable timelines, full-text search, JSON export/import, and automated GitHub Actions APK builds.
- **Quality & Reliability:** Modular `screens/` and `services/` architecture with automated CI/CD release publishing.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`ThemeData`, light/dark themes, responsive layout) |
| **State Management** | `<e.g., Provider / Riverpod / ChangeNotifier>` |
| **Local Storage / DB** | `<e.g., SQLite (sqflite) / SharedPreferences / Hive>` |
| **Media & Device APIs** | `<e.g., image_picker, path_provider, notifications, location>` |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Key Features

- **<Feature 1 Name>:** `<1–2 line explanation of what it does and why it matters.>`
- **<Feature 2 Name>:** `<1–2 line explanation.>`
- **<Feature 3 Name>:** `<1–2 line explanation.>`
- **<Feature 4 Name>:** `<1–2 line explanation.>`
- **<Feature 5 Name>:** `<1–2 line explanation.>`
- **<Feature 6 Name>:** `<1–2 line explanation.>`

---

## Screenshots

<!-- Replace or add screenshots saved inside assets/screenshots/ -->

| App Shell | `<Screen 2>` | `<Screen 3>` |
| :---: | :---: | :---: |
| ![App Shell](assets/screenshots/01-app-shell.png) | `<!-- assets/screenshots/02-...png -->` | `<!-- assets/screenshots/03-...png -->` |

---

## App Icon (Optional)

To set a custom Android app icon:
1. Upload a square PNG image to `assets/icon.png` (recommended `1024×1024`).
2. Run inside `Source-Code/`:
   ```bash
   flutter pub get
   dart run flutter_launcher_icons
   ```
3. Rebuild the app/APK.

> **No image?** Just leave it — if `assets/icon.png` isn't added, the default Flutter icon stays as-is and nothing breaks.

---

## Latest Release & APK

- **Version:** `v1.0.0`
- **Build Command:** `flutter build apk --release`
- **APK File:** [`apk/`](apk/) → `apk/<AppName>.apk`
- **Changelog Entry:** See the top section of [CHANGELOG.md](CHANGELOG.md) for the latest release notes and commit progression.

---

## Project Structure

```text
.
├── Source-Code/        # Flutter application (lib/, android/, web/, test/, pubspec.yaml)
├── apk/                # Compiled release APK build output
├── assets/
│   └── screenshots/    # App screenshots embedded in README & documentation
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Setup scripts (setup.ps1, setup.sh) & workflow instructions
├── CHANGELOG.md        # Two-commit progression log & release history
└── README.md           # Project overview & latest release documentation
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds)
- Git

### Run Locally
```bash
# 1. Clone the repository
git clone <your-repo-url>
cd <repo-folder>

# 2. Install Flutter dependencies
cd Source-Code
flutter pub get

# 3. Run the app
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
Copy the generated APK from `Source-Code/build/app/outputs/flutter-apk/app-release.apk` into `apk/<AppName>.apk`.

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze` | `<PASS / Notes>` |
| Unit & Widget Tests | `flutter test` | `<PASS / X tests passed>` |
| Release Build | `flutter build apk --release` | `<PASS / File size>` |
| Device / Emulator Test | `flutter run` | `<Device model & notes>` |

---

## Limitations & Future Scope

- **Current Limitations:** `<e.g., Local demo data only; no live cloud backend or push notifications yet.>`
- **Future Enhancements:** `<e.g., Cloud sync, authentication, real-time notifications, analytics.>`

---

## Changelog

Every milestone is tracked using a two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).


## PowerPlan App Features (25 Modules)

1. **Home Page** — Hero search bar, quick-search tags, readiness snapshot, and module directory
2. **Search Feature** — Full-text topic explorer across guides, kits, tasks, contacts, notes, records, and FAQs
3. **Power Outage Information** — Types, common causes, and glossary terms
4. **Preparation Guide** — Phased timeline with checkable preparation items
5. **Emergency Kit** — 26-item categorized checklist with custom items and progress bar
6. **Food Safety** — 4/24/48-hour rules, elapsed hours timer, and Keep vs. Discard table
7. **Water Preparation** — Household storage calculator and purification / storage guides
8. **First Aid Guide** — Cuts, burns, falls, heat exhaustion, hypothermia, and CO exposure
9. **Electrical Safety** — Do/Don't safety guides, surge protection, downed lines, and generator rules
10. **Children's Safety** — Calming tips, flameless lighting, screen-free activities, and info cards
11. **Elderly Care** — Temperature comfort, fall prevention, medication, and buddy check-ins
12. **Medical Equipment** — Backup power strategies and personal device readiness log
13. **Mobile Charging** — Battery-saver tips and charging source capacity comparison
14. **Backup Power** — Generators vs. inverters vs. power banks + Wh/Watt runtime estimator
15. **During Power Outage** — Immediate step-by-step response timeline
16. **Night-Time Safety** — Safe lighting, fall prevention, and bedtime security
17. **Weather Preparation** — Tailored checklists for storms, heatwaves, cold snaps, and cyclones
18. **Emergency Contacts** — Add, edit, delete, copy, pin, and dial (`tel:`) local emergency numbers
19. **Power Restoration** — Safe appliance reconnection and restocking steps
20. **My Checklist** — Personal task checklist with category, priority, and status filters
21. **Save Information** — Bookmark tips from any guide, create custom notes, export/import JSON backup
22. **My Record** — Journal for preparation decisions, outage logs, maintenance, and lessons learned
23. **Safety Quiz** — Interactive 15-question (or quick 5-question) quiz with instant explanations
24. **Frequently Asked Questions** — Searchable, filterable FAQ accordion (16 Q&As)
25. **Complete PowerPlan Dashboard** — Readiness ring, kit/checklist, saved notes, and records

- **Domain:** Disaster Management
- **Application Topic:** Power Outage Preparation
- **Application Name:** PowerPlan

## Tech Stack & Architecture
- **Framework:** Flutter (Material 3 UI)
- **Language:** Dart
- **Structure:**
  - `Source-Code/lib/app.dart` — App shell and bottom navigation across all modules
  - `Source-Code/lib/screens/` — Feature screens (Dashboard, Topic Explorer, Outages, Guide, Kit, Food, Water, First Aid, Electrical, Kids, Elderly, Medical, Charging, Backup, Response, Night, Weather, Contacts, Restore, Checklist, Saved, Record, Quiz, FAQ)
  - `Source-Code/lib/services/` — Domain models, calculators, checklists, and search services
- **CI/CD:** GitHub Actions (`.github/workflows/build-apk.yml`) automatically builds `app-release.apk` and publishes it to GitHub Releases.

## Getting Started
1. **Download Android APK:** Visit [GitHub Releases](https://github.com/nishanth26bscit-svg/mobapp1/releases) and download `app-release.apk`.
2. **Run Locally (Flutter SDK required):**
   ```powershell
   cd Source-Code
   flutter pub get
   flutter run
   ```
3. **Build Release APK Locally:**
   ```powershell
   cd Source-Code
   flutter build apk --release
   ```
