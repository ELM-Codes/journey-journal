# Journey Journal

A private, local-first travel journal.

| App | Folder | Stack |
|---|---|---|
| Journey Journal Mobile | `apps/mobile/` | Flutter / Dart, Swift, Kotlin |
| Journey Journal Studio | `apps/studio/` | Qt 6 / C++ (Widgets + Qt Quick) |
| Local AI layer | `native/ai/` | C/C++ (whisper.cpp, llama.cpp from Phase 0) |

Planning documents are in [`docs/`](docs/):

- [Implementation Plan and Engineering Specification](docs/Journey_Journal_Implementation_Plan_and_Engineering_Spec.md) (mobile)
- [Studio Desktop UI Framework Decision](docs/Journey_Journal_Desktop_UI_Framework_Decision.md)
- [Project Plan, Milestones and Toolchain](docs/Journey_Journal_Project_Plan_and_Toolchain.md)

## Building

**All builds are out of source.** Output goes to `../journey-journal-build/`
(a sibling of this repository), never into the source tree. The CMake projects
refuse in-source builds, and CI fails if a build leaves files behind.

```bash
scripts/build-native-ai.sh          # native/ai library + tests
scripts/build-studio.sh             # Studio app + tests (Debug)
scripts/build-studio.sh Release
scripts/build-mobile.sh test        # flutter analyze + flutter test
scripts/build-mobile.sh android     # debug APK
scripts/build-mobile.sh ios         # iOS build without code signing
scripts/check-clean-tree.sh         # verify nothing was written into the tree
scripts/clean.sh                    # delete all build output
```

Settings (override in your shell):

| Variable | Default | Meaning |
|---|---|---|
| `JJ_BUILD_ROOT` | `../journey-journal-build` | External build root |
| `JJ_QT_PREFIX` | `~/Qt/6.10.0/macos` | Qt install used for Studio |
| `CMAKE_GENERATOR` | Ninja if installed (Visual Studio on Windows) | CMake generator |

ccache is used automatically when installed.

### Build folders

| Path | Contents |
|---|---|
| `../journey-journal-build/native-ai-debug/` | native AI library |
| `../journey-journal-build/studio-debug/` | Studio app (`JourneyJournalStudio.app` on macOS) |
| `../journey-journal-build/mobile/` | Flutter, Gradle and Xcode output |

The Flutter tool always writes to `apps/mobile/build/`, so
`scripts/build-mobile.sh` makes that path a git-ignored symlink to
`../journey-journal-build/mobile/`. Tool caches that Flutter, Gradle and
CocoaPods keep inside the app folder (`.dart_tool/`, `android/.gradle/`,
`ios/Pods/`) are git-ignored.

To open Studio in Qt Creator, configure the kit's build directory to
`../journey-journal-build/studio-<config>`.

## Requirements

See section 4 of the [project plan](docs/Journey_Journal_Project_Plan_and_Toolchain.md#4-tools-required).
Minimum for the current skeleton: Git, CMake 3.22+, Ninja, Xcode, Android
Studio (SDK), Flutter 3.50, Qt 6.8+ (6.10.0 used locally).
