# PlantSafePet

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.plantsafepet`  
> **Latest Release:** `v1.0.0`  
> **Status:** Core features implemented & committed

---

## Description

**PlantSafePet** is a Flutter application that helps pet owners quickly check whether common indoor and outdoor plants are safe for **dogs**, **cats**, and **birds**. It combines an offline curated database of 42 plants with optional **Pl@ntNet v2** photo identification, independent per-species toxicity records (where unknown is never assumed safe), persistent favourites and scan history, and an emergency ingestion guide that advises contacting a veterinarian promptly.

---

## Key Features

- **Responsive Home Dashboard:** Nature-inspired Material 3 green-and-white UI (`AppTheme.light` / `AppTheme.dark`) with quick actions for **Scan Plant**, **Search Plant**, and **Emergency**, plus verified pet-safe picks.
- **Pet Preference Persistence:** Select **Dog**, **Cat**, or **Bird** once; preference is saved locally with `shared_preferences` and applied across the app.
- **Offline Plant Database (42 Plants):** Common names, scientific names, aliases, descriptions, and per-species toxicity profiles (`safe`, `caution`, `toxic`, `deadly`).
- **Separate Species Toxicity Records & Checker:** Independent lookup for dogs, cats, and birds with dangerous parts, toxic compounds, symptoms, warnings, and authoritative references (ASPCA, Merck Veterinary Manual, AAV). Missing data explicitly returns **`unknown`**.
- **Plant Search & Detail Screen:** Partial, case-insensitive, relevance-ranked search with thumbnails, loading/empty/error states, and a full `PlantDetailScreen`.
- **Camera & Image Upload:** Runtime camera permission handling, live preview, capture/retake, and gallery upload with format (`jpg`, `jpeg`, `png`, `webp`) and size (≤ 5 MB) validation.
- **Pl@ntNet v2 API Integration:** Real plant identification with top-3 species predictions, confidence bars, uncertain match warnings (< 40%), and strict error handling (never generates fake results).
- **Emergency Guide & Safety Education:** Immediate ingestion safety steps, explicit "do not use unverified home remedies" warning, veterinary hotlines, and species-specific risk education.
- **Scan History & Favourites:** Local persistent storage for previous scans and favourite plants.
- **Settings:** Default pet preference, theme mode (`System` / `Light` / `Dark`), and local data management (clear history / favourites).

---

## Setup & API Configuration

### Prerequisites
- Flutter SDK (latest stable, Dart `^3.14.3`)
- Android Studio / Android SDK & JDK (for Android builds)
- Git

### 1. Install Dependencies
```bash
cd Source-Code
flutter pub get
```

### 2. Configure the Pl@ntNet API Key (Environment Variable)
No API keys are hardcoded or committed to the repository. Obtain a free API key from [my.plantnet.org](https://my.plantnet.org/) and pass it via `--dart-define`:

```bash
# Run on Android / emulator
flutter run --dart-define=PLANTNET_API_KEY=YOUR_API_KEY

# Run on Web (Chrome)
flutter run -d chrome --web-port=8080 --dart-define=PLANTNET_API_KEY=YOUR_API_KEY

# Build Release APK
flutter build apk --release --dart-define=PLANTNET_API_KEY=YOUR_API_KEY
```

Without `PLANTNET_API_KEY`, the camera/upload scanner explicitly reports an API configuration error and never fabricates results. All offline features (database, search, toxicity checker, safe picks, emergency guide, history, favourites, settings) work without an API key.

---

## Testing & Build Commands

```bash
cd Source-Code
flutter analyze
flutter test
flutter build apk --release --dart-define=PLANTNET_API_KEY=YOUR_API_KEY
```

### Test Suites Included
- `test/widget_test.dart` — App shell renders PlantSafePet home and navigation
- `test/app_navigation_test.dart` — Home → Search → Emergency navigation flow
- `test/plant_database_test.dart` — 40+ plants, unique IDs, complete dog/cat/bird profiles
- `test/plant_search_test.dart` — Partial, case-insensitive, scientific name & alias search
- `test/toxicity_checker_test.dart` — Independent species checks and explicit `unknown` fallback
- `test/image_upload_service_test.dart` — Format, empty file, and 5 MB size validation
- `test/plant_identification_service_test.dart` — Mocked Pl@ntNet API error handling & parsing

---

## Completion Report

| Module | Status |
|---|---|
| Project configuration (`PlantSafePet`, `com.example.plantsafepet`) | Completed |
| Nature-inspired Material 3 theme & reusable widgets | Completed |
| Responsive Home, Scan, Search, Detail, Emergency, Guide, Saved, History, Settings | Completed |
| Models (`Pet`, `Plant`, `ToxicityProfile`, `Symptom`, `ScanHistoryEntry`) | Completed |
| 42-plant offline database & separate dog/cat/bird toxicity records | Completed |
| Camera, gallery upload validation & Pl@ntNet v2 API integration | Completed |
| Unit & navigation integration tests | Added |

### Pending Configuration & Known Issues
- **Pending API Key:** Supply a valid `PLANTNET_API_KEY` via `--dart-define` when testing live photo identification.
- **Local Verification:** Run `flutter pub get && flutter analyze && flutter test` and `flutter build apk --release` in your local environment to verify the full suite and generate the release APK.
- **Class Naming:** The root widget class in `lib/app.dart` is still named `RainWaterApp` (preserved for backwards compatibility with existing imports/tests); it can be renamed to `PlantSafePetApp` in a future cleanup.
- **Untracked Setup Logs:** `setup/` contains local environment/keylogger files intentionally excluded from commits.
