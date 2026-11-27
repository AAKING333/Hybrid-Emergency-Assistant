# RescueAgent — Offline-First Hybrid Emergency & Triage Assistant

Flutter (Dart) implementation of the RescueAgent PRD: Clean Architecture with Riverpod state management and an offline-first dual triage engine (Gemini Flash when online, deterministic rules + local RAG when offline).

**Application id / bundle id:** `com.rescueagent.app`

## Stage progress

- [x] **Stage 1 — Foundation, data models & local storage**
  - Flutter project scaffolding for Android, iOS, web, macOS, Linux and Windows
  - `TriageReport`, `PatientVitals`, `TriageSeverity`, `ConsciousnessLevel` domain models with Freezed + JSON serialization
  - `LocalStorageService` backed by Isar with report CRUD, patient queries and cache reset
  - Unit tests: JSON round-trip (3) and Isar CRUD (4)
- [x] **Stage 2 — Gemini triage & function calling**
  - `GeminiTriageService` with `gemini-2.0-flash` (constant `fallbackModel` for 1.5) and three tool declarations
  - `GeminiTriageClient` seam for offline mock-based tests
  - Deterministic `TriageRules` safety floor (RR > 30, no pulse or unresponsive → RED)
  - `TriageNotifier` + Riverpod states: initial, analyzing, toolCalling, completed, error
  - Unit tests: mocked Gemini JSON parsing, tool-call round trip, clinical rule compliance, notifier transitions
- [x] **Stage 3 — Offline RAG engine & manual indexer**
  - Four bundled Markdown first-aid manuals (`cpr`, `bleeding`, `burns`, `fractures`) registered as app assets
  - `LocalRAGService`: startup load/parse into Isar plus an in-memory inverted token index; `searchManuals()` returns ranked sections in <50 ms
  - `ConnectivityPlusMonitor` + `HybridTriageRepository`: online Gemini route, API failure/timeout fallback, and offline deterministic rules + local manual steps
  - Unit tests: manual parsing/indexing, exact burn steps under 50 ms, and all four routing paths (online, offline, API failure, timeout)
- [x] **Stage 4 — CBOR micro-payload & BLE peer relay**
  - `DistressPayload` compact telemetry: version byte, 16-byte UUID, epoch-ms timestamp, float32 coordinates, severity/vital bitmask and hop count
  - `CBORCompressorService`: 8-field CBOR array (~42 bytes), protocol version validation, `FormatException` for corrupt/truncated packets, and `TriageReport` <-> payload extensions
  - `BLEMeshService`: RescueAgent GATT UUIDs, peer scanning, hop increment, bounded `(patientId, timestamp)` deduplication, relay and Isar caching
  - `BleNotifier` + freezed `BleMeshState`: disabled, scanning, advertising, active and error with live peer count, broadcast status and system messages
  - Hardware seams (`BleTransport`, `BleService`, `BlePeripheral`) keep emulators/desktop/missing permissions from crashing the app
  - Unit tests: packet size, lossless round-trip, corrupt packets, hop increment, duplicate filtering, Isar peer storage, advertising and notifier transitions
- [x] **Stage 5 — UI/UX dashboard, offline maps & tactical radar**
  - Material 3 dark industrial theme with the mandated tokens: `#0D0E10` background, `#1E2228` surface, `#00838F` cyan accent and the four START severity colors
  - Reusable `TacticalCard`, `TriageStatusBadge`, `MetricGaugeTile` and `TacticalIconButton` with 48dp targets, light haptics, 8-point spacing and JetBrains Mono metrics
  - `IntakeScreen`: Riverpod-backed vitals, AVPU choice chips, symptom field with voice toggle, shimmer while evaluating and explicit engine-error state
  - `ResultScreen`: severity badge, clinical reasoning, action steps, 100 BPM visual CPR cadence timer and one-tap BLE distress broadcast
  - `RadarScreen`: CartoDB dark tiles, pulsating `CircleLayer` radar rings for the user and BLE peers, live peer-count / broadcast status bar and offline empty state
  - `MainNavigation`: Surface Slate bottom bar with cyan active indicators for intake, radar and offline manuals
  - Widget tests: theme token compliance, Riverpod state updates from intake controls, and P1 red vs P3 green result badges

## Verification

```bash
flutter pub get
flutter pub run build_runner build
flutter test
flutter analyze
```

`flutter test` passes all 42 tests and `flutter analyze` reports no issues. Generated Freezed/json_serializable/Isar adapter files are checked in so a fresh clone can run tests without code generation.

## Implementation notes

- The original `isar` / `isar_flutter_libs` packages are constrained to Dart `<3.0`; this project uses the maintained `isar_community` fork (same API, Dart 3 compatible). `build_runner` is pinned to `2.16.2` because newer releases pull `build` 5.x, which conflicts with `isar_community_generator`.
- A full report is persisted as JSON inside an Isar `StoredReport` record, with indexed scalar fields for local queries. This keeps the domain model lossless and storage concerns in `lib/infrastructure`.
- Tests initialize the Isar native core with `Isar.initializeIsarCore(download: true)`; the downloaded `libisar.dll` is gitignored.
- Stage 2 adds an optional `actionSteps` field to `TriageReport` so the `generate_action_steps` tool result is preserved for the UI; older JSON payloads without the field still deserialize.
- Gemini calls go through `GeminiTriageClient`; production uses `GenerativeModel`, tests inject canned SDK responses. The API key is read with `String.fromEnvironment('GEMINI_API_KEY')` and passed at build/run time with `--dart-define`.
- AI-proposed severity is always passed through `TriageRules.enforce`, which can escalate but never downgrade RED_IMMEDIATE indicators.
- Stage 3 keeps `ManualSearch` and `NetworkMonitor` as domain abstractions so the hybrid repository can be tested with fakes; production uses `LocalRAGService` and `ConnectivityPlusMonitor`.
- Manual chunks are persisted in a separate Isar database (`rescueagent_manuals`) from cached reports, and queries use an in-memory inverted index for sub-50 ms local search.
- The default `triageEngineProvider` now points to `HybridTriageRepository`; offline reports carry action steps pulled from the bundled manuals.
- BLE distress packets use a versioned CBOR array: `[version, UUID(16 bytes), timestampMs, lat(f32), lon(f32), severity(u8), vitalFlags(u8), hopCount(u8)]`, typically ~42 bytes and always `<= 100`.
- `flutter_reactive_ble` is central-only; peripheral advertising is attempted through the optional `com.rescueagent.app/ble_advertiser` method channel and degrades to a no-op with a system message when no native advertiser exists (emulator, desktop, permission denied).
- Peer deduplication uses a bounded FIFO of `(patientId, timestamp)` keys; a received packet is re-broadcast with `hopCount + 1` and saved to Isar as a `TriageReport` while free-text symptoms remain local.
- Stage 5 keeps all presentation code in `lib/presentation` (theme, widgets, screens, navigation) and all form state in `lib/application/intake_notifier.dart`, so the UI never owns triage logic or hardware access.
- No decorative emoji is used anywhere; all icons come from the Material `Icons.*` set. Every button, chip and icon control has a minimum `48x48 dp` hit target and triggers `HapticFeedback.lightImpact()`.
- Coordinates, vital metrics, timers and patient identifiers render with `GoogleFonts.jetBrainsMono`; body text uses the sans-serif Material theme font.
- Flutter 3.50 marks `package:flutter/material.dart` deprecated in favour of `package:material_ui/material_ui.dart`, but `flutter_map`, `shimmer` and `flutter_riverpod` still import the existing library. `analysis_options.yaml` ignores that single deprecation so third-party `Theme`/`Icon` lookups keep working at runtime.

## Recorded architectural clarifications

1. CBOR packets carry only the distress subset (UUID, timestamp, lat/lng, severity, vital bitmask) and are strictly `<= 100` bytes; full symptom text stays in local Isar storage.
2. Triage UI tokens: `GREEN_MINOR = Color(0xFF2E7D32)`, `BLACK_DECEASED = Color(0xFF424242)`.
3. All buttons, chips and icons must have a minimum `48x48 dp` hit target.
4. The Gemini key is read with `String.fromEnvironment('GEMINI_API_KEY')` (never committed).
