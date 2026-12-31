# PlantSafePet

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.plantsafepet`  
> **Latest Release:** `v1.0.0` — `apk/PlantSafePet.apk` (50.5 MB)  
> **Status:** Completed & Release APK Built

---

## Name of the App

**PlantSafePet** — A pet-safe plant identification and toxicity checker for **dogs**, **cats**, and **birds**.

---

## Parameter

| Parameter | Details |
|---|---|
| **Framework & Language** | Flutter (Dart `^3.14.3`) |
| **Target Platforms** | Android (APK release built) & Web (responsive `NavigationRail` / `NavigationBar`) |
| **Supported Pets** | Dogs, Cats, and Birds (independent species evaluation) |
| **Offline Plant Database** | 42 curated common indoor and outdoor plants |
| **External API** | Pl@ntNet v2 Identification API (`PLANTNET_API_KEY` via `--dart-define`) |
| **Local Storage** | `shared_preferences` (pet preference, favourites, scan history) |
| **UI Design System** | Material 3 green-and-white nature-inspired theme (Light, Dark, System) |
| **Upload Validation** | JPG, JPEG, PNG, WEBP; max file size **5 MB** |
| **Safety Policy** | Unknown/unverified plants are **never** assumed safe; no unverified home remedies |

---

## Sequence of Coding

1. **Project Inspection & Configuration:** Audited the template structure, renamed/configured the app as `PlantSafePet` (`com.example.plantsafepet`), and updated Android/Web manifests.
2. **Design System & Reusable Components:** Built `AppColors`, `AppTokens`, `AppTheme` (light/dark), `AppCard`, `AppPrimaryButton`, `AppSecondaryButton`, `SectionHeader`, `StatusBadge`, and `EmptyState`.
3. **Responsive Home & Navigation:** Created `DashboardScreen`, `ScanPlantScreen`, `SearchPlantScreen`, and `EmergencyScreen`, then upgraded the shell to a responsive `NavigationRail` (web/wide) and `NavigationBar` (mobile).
4. **Validated Data Models:** Defined `PetType`, `Pet`, `Symptom`, `SymptomSeverity`, `ToxicityLevel`, `ToxicityProfile`, `Plant`, and `ScanHistoryEntry`.
5. **Offline Plant Database:** Added 42 indoor/outdoor plants with common names, scientific names, aliases, descriptions, and per-species toxicity profiles.
6. **Independent Species Toxicity Records:** Added separate dog, cat, and bird records (`ToxicityStatus.unknown` fallback), `ToxicityChecker`, and `ToxicityReportCard`.
7. **Persistent Pet Preference:** Added `PetPreferenceProvider` and `PetSelector` to save and apply the active pet across the app.
8. **Search & Detail View:** Implemented relevance-ranked, partial, case-insensitive search with thumbnails, loading/empty/error states, and `PlantDetailScreen`.
9. **Camera & Gallery Upload:** Integrated `camera` + `permission_handler` (live preview, capture, retake) and `image_picker` with format/size validation.
10. **Pl@ntNet v2 API Integration:** Connected genuine plant identification using `--dart-define=PLANTNET_API_KEY` with confidence bars, uncertain-match warning (< 40%), and retryable error handling.
11. **Emergency Guide, Recommendations, History, Favourites & Settings:** Added `EmergencyScreen`, `SafeRecommendationsSection`, `ScanHistoryService` / `HistoryScreen`, `FavoritesProvider` / `FavoritesScreen`, `GuideScreen`, and `SettingsScreen`.
12. **Testing, Build & Documentation:** Added unit/integration tests, restored Android v2 scaffolding & `main.dart`, fixed the `camera_android_camerax` Gradle dependency, built `apk/PlantSafePet.apk`, and updated `README.md`.

---

## Technical Aspects

- **Architecture:** Modular `lib/` layout separating `models/`, `data/`, `services/`, `providers/`, `screens/`, `theme/`, and `widgets/`.
- **State Management:** Lightweight `ChangeNotifier` providers (`PetPreferenceProvider`, `FavoritesProvider`) bound with `ListenableBuilder`.
- **API Security:** No API keys are hardcoded or committed. Pass `PLANTNET_API_KEY` at build/run time using `--dart-define=PLANTNET_API_KEY=YOUR_KEY`.
- **Error Handling & Safety Guarantees:** Explicit typed results (`ImageUploadResult`, `PlantIdentificationResult`) with zero fake/fallback identification results and explicit `ToxicityStatus.unknown` for missing records.
- **Android Build:** Release APK (`50.5 MB`) compiled with tree-shaken Material icons (`99.5%` reduction) and `androidx.concurrent:concurrent-futures:1.2.0` compatibility fix for `camera_android_camerax`.
- **Automated Tests:** Unit and widget tests covering the plant database, relevance-ranked search, toxicity checker, image upload validation, mocked Pl@ntNet API responses, and navigation flows.

---

## End User Aspects

- **Simple Pet-First Workflow:** Choose **Dog**, **Cat**, or **Bird** once; every search, detail view, safe recommendation, and saved item adapts automatically.
- **Instant Clarity:** Color-coded badges (`Safe`, `Caution`, `Toxic`, `Deadly`, `Unknown`) and clear warning banners make critical safety information readable at a glance.
- **Offline Reliability:** All 42 plant profiles, toxicity records, search, pet-safe picks, emergency steps, scan history, and favourites work offline.
- **Actionable Emergency Support:** Clear immediate steps, warning symptoms, trusted veterinary hotlines (ASPCA, Pet Poison Helpline, Merck Veterinary Manual), and an explicit warning against unverified home remedies.
- **Accessible & Responsive UI:** Clean nature-inspired green-and-white design with System/Light/Dark theme support on both Android phones and desktop/mobile web browsers.

---

## Outcomes

- **Working Native Android APK:** Successfully built `apk/PlantSafePet.apk` (`50.5 MB` / `52,904,525` bytes).
- **Live Web App:** Runs cleanly on `http://localhost:8080` with responsive `NavigationRail` / `NavigationBar` layouts.
- **Complete Feature Set:** Delivers all planned screens, 42-plant offline database, independent species toxicity checks, camera/upload scanner, Pl@ntNet v2 API integration, persistent history/favourites/preferences, safety education, and settings.
- **Version Control:** All source code, tests, Android v2 scaffolding, build fixes, and documentation are committed and pushed to `origin/main` (`https://github.com/demo-socs/25BCS006.git`).

---

## Setup & Run

```bash
cd Source-Code
flutter pub get

# Run on Web
flutter run -d web-server --web-hostname=localhost --web-port=8080 --dart-define=PLANTNET_API_KEY=YOUR_API_KEY

# Run Tests
flutter test

# Build Release APK
flutter build apk --release --dart-define=PLANTNET_API_KEY=YOUR_API_KEY
```
