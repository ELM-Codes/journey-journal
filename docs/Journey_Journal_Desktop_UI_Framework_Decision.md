# Journey Journal Studio — Desktop UI Framework Decision

**Date:** 8 December 2026  
**Topic:** Choosing the desktop user-interface framework for Journey Journal Studio

## Executive recommendation

Use **Qt 6 with C++**, combining **Qt Widgets** for the desktop application shell and conventional data-oriented interfaces with **Qt Quick / QML** for selected highly visual and interactive surfaces.

Keep **Flutter for the iOS and Android mobile applications**, as specified in the mobile engineering spec (pure Dart domain layer, SQLite through Drift). Mobile and Studio share a **versioned journey data contract** (SQLite schema, archive format and media manifest), not application code. Studio has its own C++ application core.

This is a recommendation, not an irreversible commitment. Validate it with a small technical prototype before finalizing the architecture.

## 1. Frameworks considered

| Framework | Strengths | Trade-offs | Assessment |
|---|---|---|---|
| **Qt 6 (C++ / QML)** | Mature desktop capabilities, C++ integration, graphics, model/view architecture, cross-platform support | Framework complexity and licensing obligations need consideration | Best overall fit for Studio |
| **Flutter** | Cross-platform UI, rapid development, shared language and UI approach with mobile | Desktop conventions and specialized desktop workflows may need additional implementation | Strong alternative if UI-code reuse is the priority |
| **Tauri 2** | Web frontend flexibility, lightweight packaging, potential path toward browser-based access | WebView frontend and native C++ integration introduce another architectural boundary | Worth considering if web access becomes a primary requirement |
| **Native SwiftUI / Windows UI frameworks** | Strong platform integration and native conventions | Separate desktop UI implementations for different operating systems | Less attractive for a cross-platform desktop product |

Flutter supports desktop targets, so it remains a technically viable option. Tauri is also viable where a web-based frontend and future browser access are important. Neither is automatically superior to Qt for this particular application.

## 2. Why Qt is a good fit

Journey Journal Studio is expected to behave more like a professional desktop photography and publishing application than a conventional mobile app.

Its major workspaces include:

### Photo Library
- Large contact sheets and image collections.
- Thousands of photographs and metadata filtering.
- RAW/JPEG and processed-version relationships.
- Image comparison, duplicate detection and selection.
- Background image processing.

### Journey Explorer
- Interactive maps and GPS tracks.
- Timeline synchronized with locations and photographs.
- Stops, campsites, activities and weather history.
- Geographic and chronological navigation.

### Editorial Workspace
- Daily chapters and story organization.
- Selected photographs and alternatives.
- Captions and personal narrative.
- Page order, editorial decisions and locked selections.

### Book Designer
- Two-page spread preview.
- Drag-and-drop photographs.
- Page templates, typography, margins and bleed.
- Image cropping and print preview.
- High-resolution, print-ready PDF output.

These workflows benefit from desktop features such as dockable panels, keyboard shortcuts, multi-view interfaces, mature model/view support and close integration with native C++ processing services.

## 3. Qt Widgets versus Qt Quick / QML

Qt offers two principal UI approaches. They should be used deliberately, with a clear division of responsibilities.

### Qt Widgets — desktop application shell

Use Qt Widgets for:
- Main application window.
- Menus, toolbars and status bars.
- Dockable panels and workspace organization.
- Tables, trees and metadata browsers.
- File management and settings.
- Conventional desktop navigation and controls.

### Qt Quick / QML — custom visual surfaces

Use Qt Quick / QML for selected areas that benefit from custom rendering and rich interaction:
- Interactive book-layout canvas.
- Visual journey timeline.
- Custom image viewers and comparison surfaces.
- Rich visual interactions and transitions.
- GPU-accelerated custom graphics.

Qt supports integrating Qt Quick views into a Widgets-based application. A hybrid architecture is therefore possible without making every screen a mixture of both technologies.

## 4. Proposed high-level architecture

```text
Journey Journal Studio
│
├── Qt Widgets
│   ├── Main application window
│   ├── Menus and toolbars
│   ├── Dockable panels
│   ├── Tables and metadata browsers
│   └── Workspace navigation
│
├── Qt Quick / QML
│   ├── Book-layout canvas
│   ├── Visual timeline
│   ├── Custom image interactions
│   └── Rich visual components
│
└── Studio C++ application core
    ├── Journey domain model (implements the shared data contract)
    ├── Photo library and asset relationships
    ├── EXIF/XMP metadata
    ├── GPS and mapping services
    ├── Editorial model
    ├── Publishing and layout engine
    ├── Image-processing services
    └── AI integration services

Data and processing
├── SQLite database
├── Original and processed media assets
├── Image processing
├── Geographic services
├── Background task processing
└── PDF generation
```

The C++ core should remain independent of the desktop UI wherever practical, so that it can be tested on its own and, later, exposed through application services (see section 5).

The C++ core is **not** shared with the Flutter mobile app. The mobile spec deliberately keeps its domain layer in pure Dart, and replacing it with a C++ core over FFI would add build complexity on every platform with little benefit. The two apps stay compatible by implementing the same versioned data contract (section 5.1).

### 4.1 Build policy: out-of-source builds

Studio is built with CMake (`qt_add_executable`, `qt_add_qml_module`) and always out of source:

```bash
cmake -S apps/studio -B ../journey-journal-build/studio -DCMAKE_BUILD_TYPE=Debug
cmake --build ../journey-journal-build/studio
```

- No build artifacts, generated `moc`/`rcc`/`qmlcachegen` output or CMake cache files inside the source tree. In-source `cmake .` is not allowed.
- Qt Creator and other IDEs must be configured to use the external build directory.
- One build directory per configuration and platform (e.g. `studio-debug`, `studio-release`).
- CI verifies that a build leaves `git status` clean.

The same rule applies to the mobile app's native code (see mobile spec section 4.4).

## 5. Relationship with the mobile application

Recommended division:

- **Journey Journal Mobile:** Flutter for iOS and Android.
- **Journey Journal Studio:** Qt 6 / C++ for macOS and Windows, with Linux as a possible additional target.
- **Shared between them:** the versioned journey data contract, not code. Each app has its own domain layer: Dart on mobile, C++ in Studio.
- **Persistence:** SQLite in both apps. Studio uses its own database, which extends the shared schema with desktop-only tables.
- **Media:** Original photographs and derived versions remain linked assets; original files are preserved.

The desktop application should work independently after importing or synchronizing a journey. It should not require the phone to remain connected.

### 5.1 Shared journey data contract

The contract is the only thing both apps must agree on. It consists of:

- **Canonical SQLite schema** for the core entities defined in the mobile spec (Journey, GpsPoint, Photo, VoiceNote, Transcript, JournalEntry, WeatherSnapshot), stored as plain SQL in `database/schema/` with a schema version number. The mobile app's Drift tables are generated from or checked against it; Studio reads it directly.
- **Journey archive format:** the ZIP export from the mobile spec (JSON data, selected media, manifest with schema version and media checksums). This is how a journey moves from phone to Studio in the first release.
- **Provenance categories and identifiers:** UUIDs, UTC timestamps with original time-zone data, and the provenance labels (`USER_AUTHORED`, `AI_INFERENCE`, etc.), kept identical in both apps.

Rules:
- Studio imports archives and never writes back into a phone's database directly.
- Studio-only data (photo edit versions, RAW/JPEG pairs, editorial decisions, page layouts) lives in Studio-only tables and is not required by the mobile app.
- Changes to the contract are versioned. Both apps must reject or migrate archives with an unknown schema version, never silently drop data.
- Golden-file round-trip tests (mobile export → Studio import) run in CI for both apps.

### 5.2 Book export on mobile and in Studio

Both apps produce PDF books, at different levels:

- **Mobile:** template-based travel book export (mobile spec section 13), produced offline on the phone.
- **Studio:** full book design (two-page spreads, manual layout, cropping, bleed, print-ready output).

The two layout engines are separate. Studio may import a journey's selected photos, captions and chapters from the archive as a starting point, but it does not need to reproduce mobile templates exactly.

A future remote or browser-based interface should be possible through well-defined application services, but should not force a web architecture into the initial desktop implementation.

## 6. Licensing considerations

Qt is available under different licensing models, including open-source licenses and commercial licensing.

Before selecting Qt modules, review:
- Whether each required module is available under the intended license.
- LGPL/GPL obligations and distribution implications.
- Whether static or dynamic linking is planned.
- Whether a commercial Qt license is justified.

The licensing decision should be made before committing to modules and distribution architecture. This document is not legal advice.

## 7. Recommended next step: validate with a prototype

Before freezing the framework decision, build a small Studio prototype that tests the most demanding UI requirements.

Suggested prototype scope:

1. A Qt Widgets main window with dockable panels.
2. A large photo contact sheet with thumbnail loading in the background.
3. A custom image viewer with zoom and pan.
4. A simple synchronized timeline and map view.
5. A basic two-page book-layout canvas implemented with Qt Quick.
6. A C++ service layer that is independent of the UI.
7. Import of a journey archive exported by the mobile Phase 0/1 build.

Evaluate:
- Responsiveness with large photo collections.
- Memory use and background task behavior.
- macOS and Windows integration.
- High-DPI and multi-monitor behavior.
- Complexity of embedding Qt Quick into the Widgets shell.
- Accessibility, keyboard navigation and usability.
- Packaging, deployment and licensing.

## 8. Decision summary

**Preferred direction:** Qt 6 + C++ for Journey Journal Studio, using Qt Widgets for the desktop shell and Qt Quick / QML for selected custom visual surfaces.

**Mobile direction:** Flutter for iOS and Android.

**Core architectural principle:** Share the versioned journey data contract (schema, archive format, provenance labels), not code or the UI framework. Mobile keeps its pure Dart domain layer; Studio has its own C++ core.

**Important qualification:** Treat this as the preferred architecture pending a focused prototype and licensing review. Avoid prematurely building a remote/web interface; preserve that option through clean service boundaries.
