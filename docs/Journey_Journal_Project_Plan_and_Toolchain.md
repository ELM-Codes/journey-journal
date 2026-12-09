# Journey Journal — Project Plan, Milestones and Toolchain

**Date:** 8 December 2026
**Covers:** Journey Journal Mobile (Flutter, iOS/Android) and Journey Journal Studio (Qt 6 / C++, macOS/Windows)
**Source documents:**
- *Journey Journal — Implementation Plan and Engineering Specification* (mobile spec)
- *Journey Journal Studio — Desktop UI Framework Decision* (Studio doc)

**Staffing decision (8 Dec 2026):** one experienced full-time developer, mobile first, then Studio.

All durations are planning ranges, not guarantees. Mobile phase durations come from mobile spec section 16; Studio durations are new estimates and should be revisited after the Studio prototype (S0).

------------------------------------------------------------------------

## 1. Work breakdown

The project is split into five workstreams.

| ID | Workstream | Area |
|---|---|---|
| WS0 | Project setup and build infrastructure | Shared |
| WS1 | Shared journey data contract | Shared |
| WS2 | Journey Journal Mobile | Mobile |
| WS3 | Journey Journal Studio | Studio |
| WS4 | Quality, privacy and release | Shared |

### WS0 — Project setup and build infrastructure (1 week)

**Status:** done. All six tasks verified locally on 8 Dec 2026; first fully green CI run (all 7 jobs, including Studio on Windows and macOS) on 9 Dec 2026, commit `08198dc`.

| # | Task | Output |
|---|---|---|
| 0.1 | Create the `journey-journal/` repository with the layout from mobile spec 4.3 (including `apps/studio/`) | Repository |
| 0.2 | Set up the external build root `../journey-journal-build/` and out-of-source build scripts (mobile spec 4.4, Studio doc 4.1) | Build scripts |
| 0.3 | `.gitignore` for all build outputs, including Flutter's `build/` | Clean tree |
| 0.4 | CI pipelines: Flutter iOS/Android, native C++ AI libraries, Studio macOS/Windows | CI green on empty apps |
| 0.5 | CI check that a build leaves `git status` clean | Guard against in-source builds |
| 0.6 | Move the three planning documents into `docs/` | Docs in repo |

### WS1 — Shared journey data contract (runs alongside mobile Phases 0–1, then maintained)

**Status (9 Dec 2026):** 1.1–1.6 done and verified locally. Contract in [DATA_CONTRACT.md](DATA_CONTRACT.md), schema in `database/schema/schema_v1.sql`, golden archives in `test/fixtures/archives/`. The archive exporter and reader written for WS1.5 are the start of mobile P1's archive export.

| # | Task | Output |
|---|---|---|
| 1.1 | Write canonical SQL schema v1 for the core entities (mobile spec 11.1) in `database/schema/` | `schema_v1.sql` |
| 1.2 | Define archive format v1: ZIP layout, JSON data, manifest with schema version and media checksums | Archive spec |
| 1.3 | Fix identifiers, timestamp rules and provenance labels (mobile spec 10.2, 11) | Contract document |
| 1.4 | CI check that Drift tables match the canonical schema | Automated check |
| 1.5 | Produce golden-file archives from the mobile app (short trip, long trip, missing GPS, time-zone crossing) | `test/fixtures/archives/` |
| 1.6 | Versioning and migration rules for contract changes | Contract changelog |

### WS2 — Journey Journal Mobile (16–26 weeks)

Phases follow mobile spec section 16. Key tasks only; see the spec for full deliverables and exit criteria.

| Phase | Weeks | Main work |
|---|---|---|
| **P0 — Technical validation** | 2–3 | Flutter skeleton; native GPS spikes on iOS and Android; photo library access; audio + whisper.cpp spike; llama.cpp structured JSON spike; vision benchmark; device capability matrix |
| **P1 — Core journal and manual tracking** | 2–3 | App shell and navigation; Drift schema matching contract v1; journey CRUD; manual start/pause/resume/stop; route map and timeline; **archive export v1** (needed early by Studio) |
| **P2 — Native background tracking** | 2–4 | iOS Core Location service; Android foreground service; permission UX; sampling profiles; automatic journey suggestions; recovery and diagnostics |
| **P3 — Photo catalogue and matching** | 2–3 | PhotoKit / MediaStore; metadata and thumbnails; time and GPS matching; manual correction UI; persistent job queue |
| **P4 — Voice journal and local speech-to-text** | 2–3 | Recording and playback; whisper.cpp integration; model download and checksum check; transcript UI; translation pipeline |
| **P5 — Local text AI and photo enrichment** | 3–4 | llama.cpp integration; model registry; evidence bundle; structured generation with provenance; photo tags; optional VLM captions; resource-aware scheduler |
| **P6 — Weather, book export and archive** | 2–4 | Open-Meteo adapter; PDF templates; HTML, GPX, KML, JSON export; full ZIP archive and import validation |
| **P7 — Hardening and release** | 2–4 | Accessibility, localisation, performance, migration tests, privacy review, store disclosures, device matrix sign-off |

### WS3 — Journey Journal Studio (22–33 weeks)

| Phase | Weeks | Main work |
|---|---|---|
| **S0 — Prototype and licensing review** | 3–4 | Prototype from Studio doc section 7 (Widgets shell with docks, large contact sheet, image viewer, timeline + map, Qt Quick spread canvas, UI-independent C++ services, archive import); Qt licence and module decision; choose map, RAW and PDF libraries |
| **S1 — Application core and import** | 2–3 | Studio C++ core; Studio SQLite database (shared schema + Studio-only tables); archive v1 import with version checks; golden-file import tests; project/library management |
| **S2 — Photo Library** | 4–6 | Contact sheet for thousands of photos; background thumbnail cache; EXIF/XMP reading; RAW/JPEG and processed-version pairing; filtering; compare view; duplicate detection |
| **S3 — Journey Explorer** | 3–4 | Map with GPS tracks; timeline synchronised with map and photos; stops, campsites, activities; weather display with estimate labels |
| **S4 — Editorial Workspace** | 2–3 | Daily chapters; photo selection and alternatives; captions and narrative editing with provenance; locked selections |
| **S5 — Book Designer** | 4–6 | Two-page spread canvas (Qt Quick); page templates; drag and drop; cropping; typography, margins and bleed; print preview |
| **S6 — Print-ready PDF output** | 2–3 | High-resolution PDF; bleed and crop marks; colour handling; preflight checks against print-shop requirements; test print |
| **S7 — Hardening and release** | 2–4 | Accessibility and keyboard navigation; high-DPI and multi-monitor; performance with large libraries; macOS signing and notarisation; Windows installer and signing |

### WS4 — Quality, privacy and release (continuous)

| # | Task |
|---|---|
| 4.1 | Maintain the physical device matrix (mobile spec 17.1) and a Studio test-machine matrix (macOS Apple Silicon, Windows x64, high-DPI display) |
| 4.2 | Multilingual AI test corpus (EN, FR, ES, DE, IT) and benchmark records |
| 4.3 | Contract round-trip tests (mobile export → Studio import) in CI |
| 4.4 | Privacy review for both apps: no upload without consent, no location or transcript data in logs |
| 4.5 | Model licence and checksum verification before any model is listed in the manifest |
| 4.6 | Store listings, permission disclosures and privacy labels (App Store, Google Play) |

------------------------------------------------------------------------

## 2. Dependencies

- Studio S1 needs **archive export v1** from mobile P1 and the golden files from WS1.5.
- Studio S3 shows weather only after mobile P6 exports weather data; until then it uses fixture archives.
- Mobile P6's full archive must stay readable by Studio's v1 importer, or ship with a contract version bump and migration (WS1.6).
- Model choices locked in mobile P0 apply only to mobile. The Studio doc lists "AI integration services" in its core, but no Studio phase above schedules them: Studio 1.0 uses the AI output (captions, drafts, tags) already present in imported archives. Adding Studio-side AI would need its own phase and estimate.
- Qt licensing (S0) must be decided before S1 begins, because it affects module choice and how Studio is linked and shipped.

------------------------------------------------------------------------

## 3. Milestones

Staffing: **one developer**, working sequentially: all mobile work first, then all Studio work.

| ID | Milestone | Reached when | Week (cumulative) | Example date if work starts Mon 4 Jan 2027 |
|---|---|---|---|---|
| **M0** | Project ready | WS0 done; CI builds empty apps out of source | 1 | 8 Jan 2027 |
| **M1** | Mobile feasibility proven | Mobile P0 exit criteria met; OS floors and model choices proposed | 3–4 | 22–29 Jan 2027 |
| **M2** | Data contract v1 frozen | Schema v1, archive v1 and golden files in repo; Drift check in CI | 5–7 | Feb 2027 |
| **M3** | Mobile capture alpha | P2 and P3 done; background tracking and photo matching pass the device matrix | 9–14 | Mar–Apr 2027 |
| **M4** | Mobile AI beta | P4 and P5 done; transcription, journal drafts and photo tags work offline | 14–21 | Apr–May 2027 |
| **M5** | Mobile feature-complete | P6 done; all exports work offline; archive round-trips | 16–25 | Apr–Jun 2027 |
| **M6** | **Mobile 1.0 release** | P7 done; store submission approved | 18–29 | May–Jul 2027 |
| **M7** | Studio feasibility proven | S0 prototype evaluated; Qt licence decided; go/no-go on Qt; map and print PDF libraries chosen | 21–33 | late May–Aug 2027 |
| **M8** | Studio alpha | S1–S3 done; imports real archives; library and explorer usable | 30–46 | Jul–Nov 2027 |
| **M9** | Studio beta | S4–S6 done; a full book can be designed and exported as print-ready PDF | 38–58 | Sep 2027–Feb 2028 |
| **M10** | **Studio 1.0 release** | S7 done; signed builds for macOS and Windows | 40–62 | Oct 2027–Mar 2028 |

Notes:
- Weeks are working weeks, cumulative from project start, and add up the phase ranges in section 1. They include no buffer for holidays, illness or store review delays; dates are illustrative only.
- Total: about **40–62 working weeks** (roughly 10–15 months) to both 1.0 releases.
- **Risk of one developer, mobile first:** the data contract is frozen at M2, long before Studio is prototyped (M7). To limit this, keep contract v1 to the core entities only, put all Studio-specific data in Studio-only tables, and accept that S0 may lead to a contract v2 with a migration.
- **Option:** run Studio S0 right after M1 (mobile P0) instead of after M6. That validates Qt and the archive import before the contract freezes, but delays mobile 1.0 by 3–4 weeks. Total time is unchanged.
- While working on Studio, mobile 1.0 still needs maintenance (OS updates, bug fixes). Reserve about 10–20% of time for it after M6; this is not included in the Studio ranges.
- Each milestone is a review point: re-estimate the remaining phases using what was measured.

------------------------------------------------------------------------

## 4. Tools required

### 4.1 Hardware

| Item | Used for | Notes |
|---|---|---|
| Mac with Apple Silicon | iOS builds, macOS Studio builds, signing | Required; iOS and macOS apps can only be built on macOS. 32 GB RAM recommended for local model work |
| Windows 11 x64 PC (or cloud runner / VM) | Studio Windows builds and testing | A Windows-on-ARM VM is not enough for x64 release testing |
| Physical iPhones and Android phones | Mobile testing | At least the 7-device matrix in mobile spec 17.1, including one low-memory device |
| High-DPI and second monitor | Studio high-DPI / multi-monitor testing | |
| Colour-calibrated display and test prints | Book Designer and print PDF checks | Optional until S5–S6 |

### 4.2 Shared development tools

| Tool | Used for |
|---|---|
| Git + GitHub (or similar) | Source control, pull requests |
| CI service with macOS and Windows runners (e.g. GitHub Actions) | Builds, tests, contract checks, clean-tree check |
| CMake (3.21+) and Ninja | All C/C++ builds, out of source |
| SQLite and the `sqlite3` command-line tool | Schema work, inspecting databases |
| VS Code or another editor | General editing |
| Markdown / Pandoc | Specs and documentation |

### 4.3 Mobile app (Flutter, iOS, Android)

| Tool / library | Used for |
|---|---|
| Flutter SDK (stable) and Dart | App UI and domain layer |
| Xcode + Command Line Tools, CocoaPods or Swift Package Manager | iOS builds, Swift services, signing |
| Android Studio, Android SDK, NDK, Gradle, Kotlin | Android builds, Kotlin services, native C++ for AI |
| Drift + `build_runner` | SQLite database and migrations |
| Pigeon | Typed Dart ↔ Swift/Kotlin bridges |
| Riverpod **or** BLoC | State management (pick one; mobile spec 4.2) |
| MapLibre for Flutter | Route maps |
| Flutter `pdf` package (or equivalent) | Template PDF book export |
| whisper.cpp | Local speech-to-text |
| llama.cpp | Local text generation and translation |
| Silero VAD (or equivalent) | Voice activity detection |
| GGUF / ggml model files (Whisper, Qwen 2B/4B, optional Qwen-VL) | Local AI models; pinned revisions and checksums |
| Open-Meteo API | Weather (no key needed for non-commercial use; check terms for commercial) |
| `flutter test`, `integration_test` | Unit and integration tests |
| Xcode Instruments, Android Studio Profiler | Memory, battery, thermal measurements |

### 4.4 Studio (Qt 6, C++, macOS, Windows)

| Tool / library | Used for |
|---|---|
| Qt 6 (LTS release) via the Qt Online Installer | Framework |
| Qt modules: Core, Gui, Widgets, Quick, QuickWidgets, Sql (SQLite), Concurrent, Positioning, Svg | App shell, canvases, database, background work |
| Qt Creator (optional) | IDE; must use the external build directory |
| Apple Clang (Xcode) on macOS | Compiler |
| Visual Studio 2022 Build Tools (MSVC) on Windows | Compiler |
| Map library: MapLibre Native (Qt plugin) or Qt Location | Journey Explorer map; choose in S0 |
| Exiv2 | EXIF/XMP metadata read and write |
| LibRaw | RAW photo decoding |
| Print PDF library: Qt `QPdfWriter` for basics, or a dedicated library (e.g. PoDoFo) for bleed and print-shop requirements | Book output; choose in S0 |
| Qt Test (and optionally GoogleTest) | Unit tests |
| `macdeployqt`, `codesign`, `notarytool` | macOS packaging, signing, notarisation |
| `windeployqt`, an installer tool (MSIX or Inno Setup), `signtool` | Windows packaging and signing |

### 4.5 Accounts, licences and services

| Item | Needed for | Notes |
|---|---|---|
| Apple Developer Program | iOS device testing on more devices, TestFlight, App Store, macOS notarisation | Annual fee |
| Google Play Console | Android release | One-time registration fee |
| Windows code-signing certificate | Signed Studio installer | Avoids SmartScreen warnings |
| Qt licence decision (LGPL or commercial) | Studio distribution | Decide in S0 (Studio doc section 6) |
| Model licences | Every shipped or downloadable model | Verify before adding to the manifest |
| Model download hosting | Serving model files to the mobile app | Any static file host / CDN; downloads verified by checksum |

------------------------------------------------------------------------

## 5. Open decisions to close early

| Decision | Close by |
|---|---|
| Riverpod or BLoC | Mobile P1 start |
| Minimum iOS and Android versions | End of mobile P0 |
| Exact model revisions and quantisations | End of mobile P0 (re-checked in P5) |
| Qt licence and module list | End of Studio S0 |
| Studio map library | End of Studio S0 |
| Studio print PDF library | End of Studio S0 |
| ~~One developer or two parallel tracks~~ | Decided 8 Dec 2026: one developer |
