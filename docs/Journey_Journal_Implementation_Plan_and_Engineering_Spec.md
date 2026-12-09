# Journey Journal

## Implementation Plan and Engineering Specification

**Document status:** Engineering baseline / implementation-ready draft\
**Date:** 28 November 2026\
**Product:** Personal, local-first travel journal for iOS and Android\
**Primary hardware target:** Broad iPhone and Android device coverage\
**Photo AI policy:** Background, queued, resource-aware processing\
**Product principle:** Capture reliably first; enrich intelligently
later.

------------------------------------------------------------------------

## 1. Executive summary

Journey Journal is a private travel diary that automatically brings
together a person's photos, GPS journey, voice notes, weather and
written memories. It should work without an account or continuous
internet connection. The phone is the primary source of truth; cloud
services are optional and must never be required to record a trip or
read an existing journal.

The product has two distinct responsibilities:

1.  **Reliable capture:** record journeys, GPS points, photo metadata
    and voice notes despite intermittent connectivity and normal mobile
    operating-system background restrictions.
2.  **Thoughtful enrichment:** use local AI to transcribe speech,
    describe selected photos, translate notes and draft journal entries.
    AI work is queued and may happen later, especially while charging or
    on Wi-Fi.

The implementation should not promise identical AI performance on every
phone. "All iPhone and Android devices" is treated as a broad
compatibility objective for the core product, not a promise that every
device can run every model locally. Older devices must still be able to
capture journeys, browse photos, record audio and export a book. AI
model availability and quality adapt to the device.

### Companion desktop product

A separate desktop application, **Journey Journal Studio** (Qt 6 / C++,
macOS and Windows), is planned for photo library work, editing and full
book design. It is specified in *Journey Journal Studio --- Desktop UI
Framework Decision*. This spec covers the mobile app only. The two apps
share a versioned journey data contract (section 11.4), not code; the
mobile domain layer stays pure Dart.

### Recommended technology baseline

  -----------------------------------------------------------------------
  Area                                Decision
  ----------------------------------- -----------------------------------
  Cross-platform UI                   Flutter / Dart

  Platform-critical services          Native Swift on iOS; Kotlin on
                                      Android

  Local database                      SQLite through Drift, with
                                      versioned migrations

  Media storage                       App-managed files plus references
                                      to originals in the system photo
                                      library

  GPS                                 Core Location on iOS; Fused
                                      Location Provider / Android
                                      location APIs with a foreground
                                      service when actively tracking

  Speech-to-text                      `whisper.cpp`, wrapped behind a
                                      native C/C++ interface

  Text generation / translation       `llama.cpp` with a small quantized
                                      multilingual instruct model

  Photo understanding                 Two-level strategy: lightweight
                                      visual embeddings/classification
                                      for broad coverage; optional local
                                      VLM captioning on capable phones

  Weather                             Open-Meteo adapter, cached locally;
                                      historical weather clearly labelled
                                      as reanalysis/estimate

  Maps                                MapLibre-compatible map
                                      abstraction; offline map packs can
                                      be added as a separate capability

  Exports                             PDF, HTML, GPX, KML, JSON and
                                      complete ZIP archive

  Cloud                               Optional, opt-in, replaceable
                                      provider interface; no cloud
                                      dependency for capture
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 2. Product scope and principles

### 2.1 Required capabilities

-   Import and catalogue photos from the device photo library.
-   Read photo capture timestamps, time zone information where
    available, EXIF GPS, orientation and other useful metadata.
-   Match photos to a journey by time and location, without modifying
    the original image.
-   Record a full GPS track with configurable sampling profiles.
-   Allow both manual journey start/stop and automatic journey
    suggestions.
-   Record voice notes with timestamp and location context.
-   Transcribe voice notes locally and retain the original audio and
    transcript.
-   Translate or rewrite journal text locally where the selected model
    supports the language.
-   Enrich journeys with weather.
-   Generate editable daily summaries and journal entries from known
    facts.
-   Display a chronological timeline and route map.
-   Export a printable travel book and machine-readable journey data.
-   Work offline for capture, browsing and local AI models already
    installed.

### 2.2 Non-goals for the first release

-   Social network, public profiles or sharing feed.
-   Real-time collaboration between multiple users.
-   Automatic upload of the entire photo library.
-   Guaranteed continuous GPS sampling at an exact interval in every
    background state.
-   Fully autonomous AI-written diaries without user review.
-   Running a large vision-language model on every photo.
-   Mandatory cloud accounts, subscriptions or server-side storage.
-   Desktop photo editing, RAW workflows and manual page layout; these
    belong to Journey Journal Studio.
-   Live sync with Studio; the first release moves journeys to Studio
    through the ZIP archive export.

### 2.3 Core principles

1.  **Capture before inference.** GPS and media capture must not wait
    for AI.
2.  **Originals are immutable.** Never overwrite photos or voice
    recordings with AI outputs.
3.  **Every generated statement has provenance.** Distinguish
    user-authored facts, device metadata, external weather data and
    AI-generated interpretation.
4.  **Offline-first.** A trip can be captured, browsed and exported
    without a network connection.
5.  **Graceful degradation.** If AI is unavailable, the app remains a
    useful journal and tracker.
6.  **Explicit privacy.** No location, photo, audio or transcript is
    uploaded without a clear user action and explanation.
7.  **Battery-aware processing.** Background AI work is opportunistic
    and resumable.
8.  **User remains editor-in-chief.** AI drafts are editable and never
    silently replace user content.

------------------------------------------------------------------------

## 3. Supported devices and compatibility policy

The requested target is all iPhone and Android hardware. This requires
separating **core app compatibility** from **local AI capability**.

### 3.1 Compatibility tiers

  -------------------------------------------------------------------------------
  Tier           Device class   Core app       GPS/photo/voice   Local AI
                                               capture           
  -------------- -------------- -------------- ----------------- ----------------
  A              Recent         Full           Full, subject to  Whisper
                 flagship                      OS policies       small/medium as
                                                                 benchmarked;
                                                                 text 2B/4B;
                                                                 optional VLM

  B              Recent         Full           Full, subject to  Whisper
                 midrange                      OS policies       base/small; text
                                                                 2B or compact
                                                                 fallback; visual
                                                                 tags

  C              Older          Core features  Full where OS     Smaller ASR
                 supported                     APIs permit       model or
                 phone                                           deferred
                                                                 transcription;
                                                                 no VLM
                                                                 requirement

  D              Unsupported OS Not guaranteed Not guaranteed    Not supported
                 / obsolete                                      
                 hardware                                        
  -------------------------------------------------------------------------------

Do not use a device's marketing label as the only capability test. At
runtime, inspect available memory, storage, CPU/GPU backend, OS version,
thermal state where exposed, and model-specific requirements.

### 3.2 Proposed OS policy

Set the initial deployment floors only after a release-build spike
against the chosen Flutter and native dependencies. The product goal is
broad coverage, so do not raise minimum OS versions merely to simplify
AI integration.

-   Keep the capture and journal UI on the broadest stable
    Flutter-supported iOS and Android versions that can be tested and
    maintained.
-   Treat AI runtime requirements separately. A device may be supported
    by the app but not eligible for a particular model.
-   Maintain a compatibility matrix in CI and in the model manifest.
-   Publish the actual minimum OS versions in the store listing; do not
    imply universal support for every historical phone.

### 3.3 Device capability probe

On first launch and whenever the app updates its model catalogue,
calculate a local capability profile:

-   OS and device architecture.
-   Available storage and app storage quota.
-   Available memory estimate, where safely exposed.
-   Available inference backends.
-   Model-specific minimum memory and storage.
-   Battery state and low-power mode.
-   Whether background processing is currently permitted.

The result is a capability tier, not a device identity. Do not transmit
hardware fingerprints.

------------------------------------------------------------------------

## 4. System architecture

### 4.1 High-level design

Use Flutter for the application experience and domain workflows. Use
native platform modules for operating-system services that require
native lifecycle handling. Keep the AI engines behind a stable C ABI /
Dart FFI boundary so models and inference runtimes can be replaced
without rewriting the product.

``` text
┌───────────────────────────────────────────────────────────────┐
│                       Flutter application                     │
│ Journeys | Timeline | Map | Voice | Journal | Book | Settings  │
└──────────────────────────────┬────────────────────────────────┘
                               │ Dart domain services
┌──────────────────────────────▼────────────────────────────────┐
│                    Application / domain layer                 │
│ Journey service | Media catalogue | Timeline | Export | Sync   │
│ Job scheduler | Provenance | Weather adapter | Model manager  │
└───────────────┬───────────────────┬────────────────────────────┘
                │                   │
       ┌────────▼────────┐  ┌───────▼──────────────────────────┐
       │ Local data layer│  │ Native platform services        │
       │ SQLite / Drift  │  │ iOS: Swift / Core Location       │
       │ Media files     │  │ Android: Kotlin / location FGS   │
       │ Model catalogue │  │ PhotoKit / MediaStore            │
       │ Job queue       │  │ Audio capture / notifications    │
       └─────────────────┘  └──────────────────────────────────┘
                │
       ┌────────▼──────────────────────────────────────────────┐
       │                    Local AI layer                     │
       │ Whisper.cpp | llama.cpp | visual embedding / VLM       │
       │ model registry | resource policy | inference queue    │
       └───────────────────────────────────────────────────────┘
                │
       ┌────────▼──────────────────────────────────────────────┐
       │ Optional external adapters                            │
       │ Weather API | user-requested cloud AI | backup/sync    │
       └───────────────────────────────────────────────────────┘
```

### 4.2 Architectural boundaries

**Presentation layer** - Flutter widgets and navigation. - No direct
database or native API calls from widgets. - State management may use
Riverpod or BLoC; choose one and apply consistently. - UI should remain
responsive while indexing, transcribing or exporting.

**Domain layer** - Pure Dart entities and use cases. - Owns journey
state transitions and business rules. - Defines interfaces for location,
media, AI, weather, maps, storage and export. - Does not depend on a
particular AI model or provider.

**Platform layer** - Swift and Kotlin own lifecycle-sensitive
services. - Communicate with Dart using Pigeon-generated typed channels
or a documented MethodChannel/EventChannel contract. - Persist critical
tracking events natively before forwarding them to Dart. The app process
may be suspended or killed.

**AI layer** - Native C/C++ wrappers around inference libraries. - Model
manifest controls runtime, format, quantization, supported tasks,
language coverage, memory and storage estimates, checksums and
licenses. - A single queue coordinates expensive inference to avoid
concurrent models exhausting RAM or causing thermal throttling.

**Persistence layer** - SQLite is the source of truth for structured
data. - Filesystem stores audio, thumbnails, generated assets and
optional managed copies of photos. - Database references are stable IDs,
not transient file paths from the photo library.

### 4.3 Suggested repository layout

``` text
journey-journal/
  apps/
    mobile/
      lib/
        app/
        core/
          database/
          models/
          permissions/
          jobs/
          privacy/
          platform/
        features/
          journeys/
          tracking/
          photos/
          voice/
          timeline/
          maps/
          weather/
          journal/
          travel_book/
          settings/
      ios/
        Runner/
          Tracking/
          PhotoLibrary/
          Audio/
          BackgroundJobs/
      android/
        app/src/main/kotlin/.../
          tracking/
          media/
          audio/
          background/
    studio/            # Journey Journal Studio (Qt 6 / C++), separate spec
  native/
    ai/
      common/
      whisper/
      llama/
      vision/
    third_party/
  database/
    schema/            # canonical SQL schema, shared contract with Studio
    migrations/
  models/
    manifest/
  export/
    templates/
    assets/
  docs/
    MASTER_SPEC.md
    IMPLEMENTATION_PLAN.md
    ARCHITECTURE.md
    DATA_MODEL.md
    AI_MODEL_REGISTRY.md
    GPS_TRACKING_SPEC.md
    PRIVACY_AND_SECURITY.md
    TEST_PLAN.md
  test/
    unit/
    integration/
    fixtures/
```

### 4.4 Build policy: out-of-source builds

All compilation happens outside the source tree. Source folders contain
only source files and must not receive build artifacts.

-   **Native C/C++ (`native/ai/`, whisper.cpp, llama.cpp):** CMake with a
    separate build directory, e.g.
    `cmake -S native/ai -B ../journey-journal-build/native-ai`.
    In-source `cmake .` is not allowed.
-   **Android (Gradle):** redirect build output with `buildDir` /
    `layout.buildDirectory` to a directory outside the repository.
-   **iOS (Xcode):** use DerivedData outside the repository (the Xcode
    default) or set `-derivedDataPath` to the external build directory in
    CI and scripts.
-   **Flutter tool:** `flutter build` always writes to `build/` inside
    the app folder and this cannot be fully relocated. Treat it as a
    generated, git-ignored directory that can be deleted at any time, or
    point it to the external build root with a symlink.
-   Generated code that must be checked in (e.g. Drift or Pigeon output)
    is not a build artifact and follows normal source rules.
-   Every `build/` path is in `.gitignore`; CI verifies that a build
    leaves `git status` clean.

------------------------------------------------------------------------

## 5. Local AI model selection

The app should not depend on a single "do everything" model. Speech
recognition, photo understanding and journal writing have different
compute and quality requirements.

### 5.1 Model decision summary

  -----------------------------------------------------------------------
  Task              Primary choice    Default policy    Fallback
  ----------------- ----------------- ----------------- -----------------
  Speech-to-text    Whisper family    Base on broad     Tiny/base or
                    through           hardware; small   user-triggered
                    `whisper.cpp`     where device      transcription
                                      permits           

  Translation /     Qwen 2B-class     Quantized 2B as   Template-based
  rewriting /       multilingual      broad local       summaries;
  journal synthesis instruct model    default           optional 4B on
                    through                             capable devices
                    `llama.cpp`                         

  Photo semantic    Lightweight image Background,       EXIF, time and
  analysis          embeddings /      representative    location metadata
                    classifier        images only       only

  Rich photo        Qwen-VL 2B-class  Optional          No caption;
  captioning        model, subject to capability on     visual tags only
                    mobile validation eligible phones   

  Voice activity    Silero VAD or     Before            Fixed-duration
  detection         equivalent        transcription to  segmentation
                    lightweight local reduce wasted     
                    VAD               work              
  -----------------------------------------------------------------------

Model names and quantizations are versioned catalogue entries, not
hard-coded assumptions. Before release, pin exact model revisions,
licenses, checksums and runtime compatibility.

### 5.2 Speech recognition: Whisper.cpp

**Recommendation:** use `whisper.cpp` as the first production ASR
engine, wrapped by a project-owned native interface.

Why: - Mature C/C++ implementation. - Offline multilingual speech
recognition. - Can process completed audio files in the background. -
Supports quantized models and platform-specific acceleration paths. - A
single domain interface can hide differences between iOS and Android
builds.

Model policy: - `tiny` / `base`: lower-memory and older-device
options. - `small`: preferred quality/performance target on devices that
pass benchmarks. - `medium`: optional download for high-capability
devices or users prioritizing accuracy. - Do not make `large` a default
mobile dependency.

Use the same original recording for all reprocessing. Save transcript
segments with timestamps, language and confidence-related metadata where
available. Preserve the user's original language; translation is a
separate derived artifact.

The Flutter package ecosystem contains wrappers around Whisper.cpp, but
package maturity and platform validation vary. The production choice
should be based on a small proof-of-concept and then either adopt a
verified wrapper or maintain a thin native wrapper. Avoid allowing a
third-party Dart package's model or database assumptions to become the
domain architecture.

### 5.3 Text model: Qwen 2B-class local instruct model

**Recommended baseline:** a multilingual Qwen 2B-class instruct model in
a 4-bit quantization, served through `llama.cpp`.

Use it for: - Translation of voice transcripts. - Grammar and style
improvements. - Photo caption refinement from trusted visual tags. -
Daily summaries. - Draft journal paragraphs. - Structured extraction
into a strict JSON schema.

Why a 2B-class baseline: - Smaller models are more plausible on broad
mobile hardware than 7B--30B models. - Translation, rewriting and
summarization are bounded tasks and can be constrained with structured
inputs. - The runtime can use CPU or supported GPU acceleration
depending on device.

Optional higher-quality tier: - A 4B-class Qwen instruct model in a
suitable quantization on devices that pass memory, thermal and latency
checks. - It is an upgrade, not a prerequisite for core functionality.

Do not hard-code a particular Qwen point release until it has passed the
test corpus. The exact release may change; the app should read model
metadata from a signed or integrity-checked manifest.

### 5.4 Photo understanding: two levels

Photo processing is explicitly background work. Do not run a generative
vision model on every photo as soon as it is imported.

**Level 1 --- broad-compatibility visual indexing** - Generate a
bounded-size thumbnail. - Run lightweight image embeddings or a compact
classifier where supported. - Produce a small set of candidate tags
(landscape, city, food, vehicle, building, animal, people, night, water,
forest, mountain, etc.). - Store model version and confidence. - This
level may be disabled on low-memory devices; metadata-based cataloguing
still works.

**Level 2 --- optional VLM captioning** - Candidate: Qwen-VL 2B-class
quantized model, after a cross-platform device proof-of-concept. - Run
only on representative photos, user-selected photos, or photos that the
user marks as important. - Generate short, cautious descriptions, not
factual claims about people or exact locations. - Require a capability
check and a model download consent flow. - Do not promise VLM captioning
on older or low-memory devices.

The VLM must never infer a precise location from image content. Location
should come from EXIF or GPS track matching. If visual interpretation is
uncertain, label it as an AI suggestion.

### 5.5 Runtime strategy

Use a project-owned `AiRuntime` abstraction. Initial native engines:

-   `WhisperRuntime`: Whisper.cpp.
-   `TextGenerationRuntime`: llama.cpp.
-   `VisionRuntime`: compact embedding/classification runtime initially;
    llama.cpp multimodal or a dedicated VLM backend after validation.

Avoid coupling the app to a single Flutter package. A package such as
`local_inference_flutter` may be useful for a prototype, but its
published compatibility notes must be checked against the target device
matrix; a successful build is not proof of reliable Android inference
across devices.

### 5.6 Model catalogue and installation

Each model entry must contain:

``` json
{
  "id": "asr.whisper.small",
  "task": "speech_to_text",
  "runtime": "whisper.cpp",
  "revision": "pinned-model-revision",
  "format": "ggml-or-runtime-native-format",
  "quantization": "quantized-variant",
  "languages": ["multilingual"],
  "estimated_download_bytes": 0,
  "minimum_free_storage_bytes": 0,
  "minimum_memory_bytes": 0,
  "supported_platforms": ["ios", "android"],
  "license_id": "verified-license",
  "sha256": "verified-checksum",
  "recommended": true
}
```

The values above are schema examples, not a real model manifest. Never
ship placeholder hashes or guessed memory requirements.

Model manager requirements: - User-initiated download or explicit
first-use consent. - Show model size, purpose, supported device classes
and license. - Resume interrupted downloads. - Verify checksum before
activation. - Keep the previous working model until the new model is
verified. - Allow model deletion without deleting transcripts or journal
content. - Wi-Fi-only and charging-only preferences. - Record model
version for every generated artifact. - Download weights separately from
the app binary unless store policy and model licensing clearly permit
bundling.

### 5.7 Inference policy and resource scheduling

Only one large inference model should normally be resident at a time.
Prioritize: 1. User-requested transcription or journal action. 2.
User-requested photo analysis. 3. Background transcription. 4.
Background photo indexing/captioning. 5. Re-generation of existing AI
content.

Pause or defer background inference when: - Battery is low or Low Power
/ Battery Saver mode is active. - Device is thermally constrained. -
Storage is low. - The user is actively recording GPS and the device is
under load. - The operating system suspends background execution.

Inference jobs must be idempotent, cancellable and resumable. Persist
job state before starting expensive work.

------------------------------------------------------------------------

## 6. Journey capture and GPS tracking

### 6.1 Journey state machine

``` text
IDLE
  └─ manual start / automatic movement candidate → CANDIDATE

CANDIDATE
  ├─ confirmed movement or manual confirmation → RECORDING
  └─ movement disappears / user rejects → IDLE

RECORDING
  ├─ temporary stop → STATIONARY / PAUSE SUGGESTION
  ├─ manual pause → PAUSED
  ├─ manual stop → COMPLETED
  └─ likely journey end → STOP SUGGESTION

PAUSED
  ├─ movement resumes / manual resume → RECORDING
  └─ manual finish → COMPLETED

STOP SUGGESTION
  ├─ resume → RECORDING
  ├─ pause → PAUSED
  └─ finish → COMPLETED
```

Never automatically finish a journey solely because the user is
stationary. A traveller may be camping, taking photographs, visiting a
museum or resting.

### 6.2 Sampling profiles

Expose simple profiles and an advanced setting.

  -----------------------------------------------------------------------------
  Profile              Target interval   Distance threshold Typical use
  --------------- -------------------- -------------------- -------------------
  Power saving         60--120 seconds            50--100 m Long road trip /
                                                            battery-sensitive

  Balanced              15--30 seconds             20--50 m General travel

  Detailed               5--10 seconds              5--15 m Hiking / city
                                                            walking
  -----------------------------------------------------------------------------

These are requested sampling targets, not guarantees. The operating
system may batch, delay or suppress background updates. The app should
record actual timestamps and quality rather than fabricate evenly spaced
points.

Use adaptive sampling: - Increase frequency during meaningful
movement. - Reduce frequency when stationary. - Keep a maximum gap
policy for active recording where OS permissions allow. - Use distance
filtering to reduce redundant points. - Record accuracy and rejected
points for diagnostics.

### 6.3 GPS point schema

Store at least: - `id` - `journey_id` - `timestamp_utc` - `latitude` -
`longitude` - `horizontal_accuracy_m` - `altitude_m` nullable -
`vertical_accuracy_m` nullable - `speed_mps` nullable - `course_degrees`
nullable - `source` (GNSS, fused, imported, corrected) - `is_mock` /
integrity flag where platform exposes it - `recording_profile` -
`quality_flags`

Do not discard low-accuracy points without recording why. Filtering
should be configurable and reversible where possible.

### 6.4 iOS implementation

Use Core Location from a native Swift service: - Request permissions
contextually and explain the feature before prompting. - Support
foreground and background location modes only while the user has enabled
journey tracking. - Configure activity type and desired accuracy based
on selected profile. - Persist received location batches immediately to
a native queue or shared database bridge. - Handle authorization
changes, reduced accuracy, background relaunch and location-service
disablement. - Provide a persistent in-app recording state and a clear
way to stop tracking.

iOS background location behavior is controlled by the operating system.
The app must be tested on real devices with screen locked, app
backgrounded, low power mode, permission changes and process termination
scenarios.

### 6.5 Android implementation

Use a native Kotlin foreground service for an active user-visible
tracking session: - Display an ongoing notification while tracking. -
Use the Fused Location Provider where available, with platform location
APIs as appropriate. - Request foreground-service and location
permissions according to the target Android SDK. - Handle approximate
versus precise location. - Handle notification denial and OS-specific
background restrictions gracefully. - Persist location batches
independently of the Flutter activity lifecycle. - Use WorkManager for
deferred, deferrable processing---not as a substitute for a continuous
GPS tracking service.

Test vendor-specific battery management behavior on Pixel, Samsung and
at least one other manufacturer.

### 6.6 Automatic journey suggestions

Automatic detection should be conservative and user-controlled: -
Activity recognition / motion signals. - Significant displacement over a
time window. - Walking, cycling or vehicle-like speed patterns. - Long
stationary periods. - Optional user-defined home/work exclusions.

Automatic detection creates a suggestion or candidate journey. It should
not silently start an intrusive recording session without the user
enabling that behavior in settings.

------------------------------------------------------------------------

## 7. Photo catalogue and journey matching

### 7.1 Photo ingestion

Use native photo-library APIs: - iOS: PhotoKit. - Android: MediaStore
and supported photo picker APIs.

Store a stable asset reference and the metadata needed by the journal.
Request only the photo-library access required by the user's selected
import mode. Support limited/selected photo access on platforms that
provide it.

Do not duplicate originals by default. Offer an optional "copy into
Journey Journal" mode for users who want an independent archive.

### 7.2 Metadata captured

-   Asset identifier / content URI.
-   Capture timestamp and available time-zone offset.
-   EXIF GPS coordinates and altitude when present.
-   Width, height, orientation and media type.
-   File size and content hash when feasible.
-   Thumbnail location.
-   Import timestamp.
-   Source and confidence for any inferred location.

### 7.3 Photo-to-journey matching

Use deterministic matching before AI: 1. Match photo timestamp to
journey start/end. 2. If EXIF GPS exists, compare against route geometry
and time. 3. If EXIF GPS is missing, interpolate only when surrounding
GPS points are sufficiently close in time and accuracy. 4. Mark the
result as `EXIF`, `GPS_INTERPOLATED`, `TIME_ONLY` or `USER_CONFIRMED`.
5. Allow manual reassignment and correction.

Never present a time-only match as an exact GPS position.

### 7.4 Background photo-processing queue

The queue is persistent and can be paused/restarted.

Stages: 1. Discover new assets. 2. Read metadata. 3. Create thumbnail.
4. Match to journey. 5. Generate visual embedding/tags if the device
qualifies. 6. Generate caption only if enabled and eligible. 7. Offer
caption to user for review or include it as an explicitly AI-generated
draft.

Default scheduling: - Run when the app is foregrounded and idle. - Use
OS background task mechanisms for deferred batches. - Prefer charging
and Wi-Fi when configured. - Use small batches and stop when resource
conditions deteriorate. - Continue from the last completed stage after
interruption.

Background task APIs are best-effort, not an exact scheduling guarantee.
The app must not rely on a background task running at a particular time.

------------------------------------------------------------------------

## 8. Voice journaling

### 8.1 Capture workflow

-   User taps record; optionally supports a lock-screen/notification
    shortcut where platform rules permit.
-   Capture audio to a durable local file.
-   Save start/end timestamps and location context.
-   Use a robust audio format such as AAC/M4A for storage; convert to
    the ASR engine's required PCM format in a temporary workspace.
-   Save the recording before starting transcription.
-   Allow playback, rename, delete and re-transcribe.

### 8.2 Transcript data

Store separately: - Original audio asset. - Original-language
transcript. - Detected or user-selected language. - Timestamped
segments. - Translation(s). - Edited transcript. -
Model/runtime/version. - User correction status.

Never replace the original transcript when the user edits a translation
or polished version.

### 8.3 Local translation

Whisper can provide transcription and some translation behavior, but the
preferred workflow is: 1. Transcribe in the spoken language. 2. Retain
that transcript. 3. Translate with the local text model into the
selected journal language. 4. Preserve both versions and allow editing.

If the local model is unavailable or the language pair is weak, show the
original transcript and offer an explicit cloud fallback only if the
user enables it.

------------------------------------------------------------------------

## 9. Weather integration

Use an adapter interface so the provider can be changed later.
Open-Meteo is the initial provider candidate.

### 9.1 Data strategy

-   Fetch weather after a journey is completed or when the user requests
    it.
-   Select representative route points and timestamps rather than
    requesting weather for every GPS point.
-   Cache responses and avoid repeated calls.
-   Use forecast data for current/future journeys and
    historical/reanalysis data for completed journeys.
-   Label historical reanalysis as an estimate, not an exact measurement
    from the user's precise location.
-   Store provider, retrieval timestamp, coordinates, model/source and
    units.

### 9.2 Useful fields

-   Temperature.
-   Apparent temperature where available.
-   Precipitation / rain.
-   Wind speed and direction.
-   Cloud cover.
-   Relative humidity.
-   Weather code / human-readable condition.
-   Sunrise/sunset where useful.

Weather enriches the journal but must not be represented as a direct
sensor observation unless it came from a real nearby observation station
and the source is recorded.

------------------------------------------------------------------------

## 10. Journal generation and provenance

### 10.1 Generation pipeline

Do not send an unbounded GPS track or every photo to the LLM. First
build a compact, structured "journey evidence bundle":

-   Journey dates and local time zone.
-   Route summary and meaningful stops.
-   Photo timestamps, confirmed/inferred locations and reviewed
    captions.
-   Voice-note transcripts.
-   Weather snapshots and their source labels.
-   User-written notes.
-   Any explicit user corrections.

Then ask the local model to produce: - Journey title suggestions. -
Short overview. - Daily summaries. - Photo captions. - A chronological
narrative draft. - Highlights and places visited, only when supported by
evidence.

### 10.2 Provenance categories

Every generated paragraph or claim should carry a provenance category: -
`USER_AUTHORED` - `DEVICE_METADATA` - `GPS_DERIVED` -
`WEATHER_PROVIDER` - `AI_INFERENCE` - `USER_CONFIRMED_AI`

The UI should make it possible to inspect and correct AI-derived
content.

### 10.3 Prompt and output constraints

-   Use a strict JSON schema for structured generation.
-   Include only facts needed for the current task.
-   Tell the model not to invent places, activities, people,
    conversations or weather.
-   Ask it to say when evidence is insufficient.
-   Do not infer sensitive attributes about people in photos.
-   Never infer exact location from image appearance.
-   Keep raw source text available for audit and editing.
-   Validate model output before storing it.

### 10.4 Human review

Default mode is **assisted journal**: - Generate drafts. - Show the
supporting photos, voice notes and metadata. - Let the user edit and
approve. - Do not automatically publish, share or upload generated
content.

An optional "auto-draft" setting may generate entries in the background,
but the entries remain visibly marked as drafts until reviewed.

------------------------------------------------------------------------

## 11. Data model

Use UUIDs for application-level IDs. Store timestamps in UTC and retain
the original local time-zone identifier/offset for display and book
layout.

### 11.1 Core entities

**Journey** - `id` - `title` - `description` - `start_utc`, `end_utc` -
`start_timezone_id`, `end_timezone_id` - `status` -
`recording_profile` - `created_at`, `updated_at`

**GpsPoint** - `id`, `journey_id` - `timestamp_utc` - `latitude`,
`longitude` - `horizontal_accuracy_m` - `altitude_m`,
`vertical_accuracy_m` - `speed_mps`, `course_degrees` - `source`,
`quality_flags`

**Photo** - `id` - `external_asset_id` - `managed_file_path` nullable -
`capture_utc` - `capture_timezone_offset` nullable - `exif_latitude`,
`exif_longitude` nullable - `matched_latitude`, `matched_longitude`
nullable - `location_source`, `location_confidence` - `journey_id`
nullable - `thumbnail_path` - `metadata_json`

**VoiceNote** - `id`, `journey_id` - `audio_file_path` - `start_utc`,
`end_utc` - `latitude`, `longitude` nullable - `status`

**Transcript** - `id`, `voice_note_id` - `language` - `text` -
`segments_json` - `is_original` - `model_id`, `model_revision` -
`created_at`

**JournalEntry** - `id`, `journey_id` - `date_local` - `language` -
`title`, `body` - `status` (draft/reviewed/final) - `provenance_json` -
`model_id`, `model_revision` - `created_at`, `updated_at`

**WeatherSnapshot** - `id`, `journey_id` - `timestamp_utc` - `latitude`,
`longitude` - `provider`, `provider_model` - `data_json` -
`is_reanalysis_estimate`

**AiJob** - `id` - `job_type` - `entity_id` - `status` - `priority` -
`attempt_count` - `created_at`, `updated_at` - `input_version` -
`error_code`, `error_message`

**ModelInstallation** - `model_id`, `revision` - `file_path` -
`checksum` - `installed_at` - `is_active`

### 11.2 Relationships and indexes

-   Journey has many GPS points, photos, voice notes, journal entries
    and weather snapshots.
-   Voice note has one or more transcript versions.
-   Photo may be linked to one journey and optionally to a nearby route
    segment.
-   Journal entries may reference multiple evidence items.
-   Index `GpsPoint(journey_id, timestamp_utc)`.
-   Index `Photo(capture_utc)`, `Photo(journey_id)`.
-   Index `VoiceNote(journey_id, start_utc)`.
-   Index `AiJob(status, priority, created_at)`.

### 11.3 Database requirements

-   Versioned migrations.
-   Transactional writes for journey state and tracking batches.
-   WAL mode where appropriate.
-   Periodic integrity checks.
-   Explicit retention and deletion behavior.
-   Export/import schema versioning.
-   Never store model weights inside SQLite.

### 11.4 Shared journey data contract with Studio

**The full contract is in [DATA_CONTRACT.md](DATA_CONTRACT.md)** and the
canonical schema in `database/schema/schema_v1.sql`. Where they differ from
the entity lists in 11.1 (time as INTEGER milliseconds, transcript `kind`,
added columns), the contract is authoritative; see `database/CHANGELOG.md`.

The core entities in 11.1, their identifiers and the provenance
categories in 10.2 form a contract shared with Journey Journal Studio.

-   The canonical schema is plain SQL in `database/schema/` with a
    schema version number. Drift table definitions must match it; a CI
    check compares them.
-   The ZIP archive export (section 13) is the interchange format for
    moving a journey to Studio. Its manifest carries the schema version
    and media checksums.
-   Mobile-only operational tables (`AiJob`, `ModelInstallation`) are not
    part of the contract and are not exported.
-   Contract changes are versioned. Readers must migrate or reject an
    unknown schema version, never silently drop data.
-   Golden-file archives produced by the mobile app are used in Studio's
    import tests.

------------------------------------------------------------------------

## 12. Timeline, maps and route playback

The journey timeline is the primary user experience.

It should combine: - GPS route. - Photo thumbnails positioned by
time/location. - Voice-note markers. - Journal entries. - Stops and
manually pinned locations. - Weather summaries.

When a photo lacks GPS, show it on the timeline by time but do not place
it at an invented route coordinate.

Route playback: - Animate the route chronologically. - Reveal photos and
voice notes as the playhead reaches their timestamps. - Allow speed
control and jump-to-day. - Preserve the original GPS points;
simplification is only for map rendering and export size.

Offline maps are a separate feature and should be evaluated for
licensing, storage footprint and regional download UX before inclusion.

------------------------------------------------------------------------

## 13. Travel book and export

Travel book export is a required feature, not a later enhancement.

### 13.1 Export formats

  Format        Purpose
  ------------- ----------------------------------------------------
  PDF           Printable travel book
  HTML          Interactive journal with photos and maps
  GPX           GPS route interchange
  KML           Mapping application interchange
  JSON          Structured data backup
  ZIP archive   Complete portable archive including selected media

### 13.2 PDF book structure

-   Cover with trip title, dates and hero image.
-   Overview and route map.
-   One chapter per day.
-   Daily route map and weather summary.
-   Selected photos with captions and locations.
-   Voice-note transcript excerpts.
-   Stops and highlights.
-   Final trip summary.

Templates: - Minimalist photo journal. - Road-trip diary. -
Hiking/outdoor journal. - Chronological photo album.

### 13.3 Export rules

-   User chooses which photos and audio to include.
-   PDF can include transcript excerpts without embedding audio.
-   Full archive can include original audio and selected photos.
-   Include provenance labels for AI-generated captions where
    appropriate.
-   Export must work offline.
-   Include a manifest with schema version and media checksums.
-   Never silently include private content the user excluded.

Use a real PDF layout engine with pagination, typography, image sizing
and map rendering. Do not build the PDF by taking screenshots of app
screens.

Mobile book export is template-based. Manual spread layout, cropping,
bleed and print-shop output are Studio features with their own layout
engine; the mobile export does not need to match Studio's output.

------------------------------------------------------------------------

## 14. Privacy and security

-   No account required for local use.
-   No upload of photos, GPS, voice, transcripts or journal text without
    explicit consent.
-   Encrypt sensitive local data at rest using platform-protected keys
    where feasible.
-   Store encryption keys in iOS Keychain / Android Keystore.
-   Exclude large model files and regenerable caches from device backups
    where appropriate; make user data backup policy explicit.
-   Avoid writing precise location or transcript content to diagnostic
    logs.
-   Provide "export all data" and "delete all local data".
-   Clearly indicate when GPS recording is active.
-   Explain permissions in context and provide a graceful degraded mode
    when denied.
-   Cloud AI fallback must show what data will be sent and request
    confirmation.
-   API credentials must not be embedded in the mobile application. If a
    cloud provider requires a secret, use a backend proxy or a
    user-supplied key stored securely, with a clear explanation.

------------------------------------------------------------------------

## 15. Background execution and job orchestration

### 15.1 Separate continuous capture from deferrable work

GPS tracking and audio recording are user-visible capture sessions and
require native platform lifecycle handling. Photo indexing,
transcription and AI enrichment are deferrable jobs.

Do not try to implement both with one generic background scheduler.

### 15.2 Job types

-   `PHOTO_DISCOVERY`
-   `PHOTO_METADATA`
-   `PHOTO_THUMBNAIL`
-   `PHOTO_EMBEDDING`
-   `PHOTO_CAPTION`
-   `AUDIO_TRANSCRIPTION`
-   `TRANSCRIPT_TRANSLATION`
-   `WEATHER_ENRICHMENT`
-   `JOURNAL_DRAFT`
-   `BOOK_EXPORT`

### 15.3 Job state machine

`QUEUED → RUNNING → SUCCEEDED`

Other terminal/intermediate states: - `PAUSED_RESOURCE` -
`WAITING_NETWORK` - `WAITING_CHARGING` - `FAILED_RETRYABLE` -
`FAILED_PERMANENT` - `CANCELLED`

Persist checkpoints and input versions. If the source photo, transcript
or journal changes, invalidate only dependent outputs.

### 15.4 Platform scheduling

-   iOS: BGTaskScheduler for permitted deferred work; do not assume
    exact execution time.
-   Android: WorkManager for deferrable work with constraints;
    foreground service only for user-visible ongoing capture such as GPS
    tracking.
-   Foreground app execution should also drain the queue when resources
    permit.
-   A missed background window must never cause data loss.

------------------------------------------------------------------------

## 16. Implementation plan and milestones

The most important risk is not the Flutter UI; it is reliable background
capture across two operating systems and local AI performance on the
oldest supported devices. Validate those early.

### Phase 0 --- Technical validation (2--3 weeks)

**Deliverables** - Flutter app skeleton with native iOS and Android
builds. - Native location proof-of-concept on physical devices. - Photo
library access proof-of-concept. - Audio recording and Whisper.cpp
proof-of-concept. - llama.cpp text generation proof-of-concept. - Vision
embedding/VLM benchmark on representative devices. - Initial device
capability matrix.

**Exit criteria** - Background GPS track survives screen lock and normal
app switching. - Audio file is durable before transcription begins. -
ASR runs offline on at least one older and one recent device per
platform. - Text model can produce valid structured JSON. - Memory,
latency, battery and thermal data are recorded. - Unsupported AI
capability degrades without breaking core app behavior.

### Phase 1 --- Core journal and manual tracking (2--3 weeks)

**Deliverables** - Navigation and app shell. - SQLite schema and
migrations. - Journey CRUD. - Manual start/pause/resume/stop. - GPS
route map and timeline. - Local data export skeleton.

**Exit criteria** - A journey can be recorded, closed, reopened and
edited offline. - GPS points are persisted with timestamps and
accuracy. - Journey state survives app restart.

### Phase 2 --- Reliable native background tracking (2--4 weeks)

**Deliverables** - iOS Core Location service. - Android foreground
location service. - Permission UX and recording notification/status. -
Sampling profiles and adaptive filters. - Automatic journey
suggestions. - Recovery and diagnostics.

**Exit criteria** - Test matrix passes with screen locked, app
backgrounded, permission changes and low-power scenarios. - No false
claim of exact interval guarantees. - User can always identify and stop
an active recording.

### Phase 3 --- Photo catalogue and matching (2--3 weeks)

**Deliverables** - PhotoKit and MediaStore integration. - Metadata
ingestion and thumbnailing. - Time-based and GPS-based journey
matching. - Manual correction UI. - Persistent background processing
queue.

**Exit criteria** - Originals remain unchanged. - Limited photo-library
permissions work. - Missing GPS is clearly distinguished from inferred
location. - Queue resumes after app termination/restart.

### Phase 4 --- Voice journal and local ASR (2--3 weeks)

**Deliverables** - Voice recording and playback. - Whisper.cpp runtime
integration. - Model download/verification. - Timestamped transcript
UI. - Original transcript preservation. - Local translation pipeline.

**Exit criteria** - Voice notes are recorded offline. - Transcription
can be retried without re-recording. - User edits do not overwrite
original transcript. - Model download can resume and checksum is
verified.

### Phase 5 --- Local text AI and photo enrichment (3--4 weeks)

**Deliverables** - llama.cpp runtime integration. - Model registry and
capability checks. - Journal evidence-bundle builder. - Structured
generation and provenance. - Lightweight photo tagging. - Optional VLM
captioning behind device eligibility. - Resource-aware inference
scheduler.

**Exit criteria** - AI output validates against schema. - Every
generated item stores model/version and provenance. - Background jobs
pause for low battery/thermal pressure. - Low-tier devices remain fully
usable without a VLM.

### Phase 6 --- Weather, book export and archive (2--4 weeks)

**Deliverables** - Weather provider adapter and cache. - Historical
weather enrichment with estimate labels. - PDF templates. - HTML
export. - GPX/KML/JSON export. - ZIP archive and import validation.

**Exit criteria** - Export works offline from already stored data. - PDF
pagination and photo layout are tested on long trips. - JSON/ZIP archive
round-trips without losing core records. - Weather source and estimate
status are visible.

### Phase 7 --- Hardening and release (2--4 weeks)

**Deliverables** - Accessibility and localization. - Battery/performance
optimization. - Crash recovery and migration tests. - Privacy review. -
App Store / Play Store permission disclosures. - Device compatibility
matrix. - Backup/restore validation.

**Indicative schedule:** approximately 16--26 weeks for one experienced
full-time developer, depending on quality bar, test-device availability
and the amount of native background work. This is a planning range, not
a guarantee. A small team can shorten elapsed time but adds coordination
and integration work.

------------------------------------------------------------------------

## 17. Test and acceptance strategy

### 17.1 Device matrix

At minimum test: - Older supported iPhone. - Recent standard iPhone. -
Recent Pro iPhone. - Older supported Android from a major OEM. -
Midrange Android. - Recent Pixel-class Android. - Recent Samsung-class
Android.

Test real devices, not simulators alone. Keep at least one low-memory
device in continuous regression.

### 17.2 GPS tests

-   Screen on/off.
-   App foreground/background.
-   App process killed and relaunched.
-   Low Power / Battery Saver.
-   Precise versus approximate permission.
-   Location permission revoked during a trip.
-   Location services disabled.
-   Indoor / poor GPS accuracy.
-   Long stationary stop during an active trip.
-   Crossing time zones and daylight-saving transitions.

### 17.3 AI tests

Create a fixed multilingual test corpus with English, French, Spanish,
German and Italian examples.

Measure: - ASR word error rate and proper-noun handling. - Translation
adequacy and preservation of names/places. - Journal factuality against
the evidence bundle. - JSON schema validity. - Cold-start and warm-start
latency. - Peak memory. - Battery consumption. - Thermal throttling. -
Behavior under low storage and interruption.

### 17.4 Data integrity tests

-   Duplicate photo imports.
-   Photo metadata with and without EXIF GPS.
-   Time-zone offset and daylight-saving edge cases.
-   Interrupted audio write.
-   Interrupted model download.
-   Database migration with a large journal.
-   ZIP export/import round-trip.
-   User deletion of a source photo from the system library.
-   Reassignment of photos between journeys.

### 17.5 Product acceptance criteria

A release candidate is acceptable when: - Core capture and browsing work
without network access. - The app never loses already committed GPS
points or voice files during normal interruption. - GPS sampling is
represented honestly, with actual timestamps and accuracy. - Photo
matching explains whether a location is EXIF, inferred or manually
confirmed. - AI outputs are editable and traceable to their source
evidence and model version. - Low-capability phones can use the journal
without installing a generative model. - Weather and export features
work without making cloud AI mandatory. - The user can export and delete
their complete journal.

------------------------------------------------------------------------

## 18. Key technical risks and mitigations

  -----------------------------------------------------------------------
  Risk                    Impact                  Mitigation
  ----------------------- ----------------------- -----------------------
  Mobile OS suspends      Missing GPS points or   Native capture
  background work         delayed AI              services; persist
                                                  immediately;
                                                  best-effort job queue;
                                                  honest gaps

  Android OEM battery     Inconsistent tracking   Real-device OEM
  restrictions                                    testing; foreground
                                                  notification; user
                                                  guidance

  Local model too large   AI unavailable          Capability tiers; 2B
  for older phones                                baseline; smaller ASR;
                                                  no-AI fallback

  Thermal throttling      Slow or failed          One model resident;
                          inference               short batches; pause
                                                  under thermal pressure

  Photo library           Missing media           Reconcile assets; show
  permission changes      references              unavailable items;
                                                  never assume permanent
                                                  access

  AI invents details      Incorrect journal       Evidence bundles,
                                                  schema validation,
                                                  provenance, human
                                                  review

  Model/runtime package   Build instability       Native adapter
  churn                                           boundary; pin versions;
                                                  integration tests

  Weather reanalysis      Misleading travel       Label estimates and
  mistaken for            history                 preserve source
  observation                                     metadata

  Export complexity       Poor book layout or     Dedicated export
                          incomplete archive      module; golden-file and
                                                  round-trip tests
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 19. Decisions to lock before implementation

These decisions can be made now:

1.  Flutter UI with native Swift/Kotlin capture services.
2.  SQLite/Drift local-first persistence.
3.  Whisper.cpp for local speech recognition.
4.  llama.cpp behind a project-owned interface for local text
    generation.
5.  2B-class quantized multilingual instruct model as the broad local
    text baseline; 4B optional.
6.  Two-level photo AI: lightweight tags broadly; VLM captioning only on
    eligible devices.
7.  Background photo processing with charging/Wi-Fi preferences.
8.  Open-Meteo as the first weather adapter, with historical estimates
    labelled.
9.  PDF, HTML, GPX, KML, JSON and ZIP exports.
10. No mandatory account or cloud backend.
11. Mobile and Studio share a versioned data contract (canonical SQL
    schema, ZIP archive, provenance labels), not code. The mobile domain
    layer stays pure Dart.

Before freezing exact model binaries, run Phase 0 benchmarks on the
oldest iPhone and Android devices that will be supported. Exact model
revisions, quantizations, OS floors and minimum memory requirements are
evidence-based release decisions, not assumptions.

------------------------------------------------------------------------

## 20. Reference material

The following sources informed the initial technical choices. Recheck
the documentation and release notes before pinning dependency versions.

-   Whisper.cpp project: https://github.com/ggml-org/whisper.cpp
-   Whisper.cpp Flutter wrapper candidate (`whisper_cpp_flutter_plus`):
    https://pub.dev/packages/whisper_cpp_flutter_plus
-   Whisper GGML Flutter wrapper candidate:
    https://pub.dev/packages/whisper_ggml_plus
-   llama.cpp project: https://github.com/ggml-org/llama.cpp
-   Local inference Flutter package candidate:
    https://pub.dev/packages/local_inference_flutter
-   Android on-device AI overview:
    https://developer.android.com/ai/overview
-   Open-Meteo API documentation: https://open-meteo.com/en/docs
-   Open-Meteo historical weather documentation:
    https://open-meteo.com/en/docs/historical-weather-api
-   Apple Core Location documentation:
    https://developer.apple.com/documentation/corelocation
-   Apple PhotoKit documentation:
    https://developer.apple.com/documentation/photokit
-   Android background location documentation:
    https://developer.android.com/develop/sensors-and-location/location/background

### Notes on third-party Flutter AI packages

Flutter packages are useful integration candidates, not architectural
foundations. For example, a current local-inference package documents
successful iOS execution but explicitly notes limited Android device
validation. Another llama.cpp Flutter package documents that its Android
backend is not yet available. Therefore, Journey Journal should own a
small, testable native adapter layer and adopt a package only after it
passes the app's own device matrix.

------------------------------------------------------------------------

## Appendix A --- Initial user stories

### Journey capture

-   As a traveller, I can start and stop a journey manually.
-   As a traveller, I can configure a GPS sampling profile.
-   As a traveller, I can receive a suggestion when movement looks like
    a new journey.
-   As a traveller, I can pause at a campsite or attraction without
    ending the journey.
-   As a traveller, I can see when tracking is active and how accurate
    the route is.

### Photos

-   As a traveller, I can see photos in chronological order.
-   As a traveller, I can see whether a photo's location came from EXIF,
    route matching or manual correction.
-   As a traveller, I can let the app analyze photos in the background.
-   As a traveller, I can disable AI analysis and still use photo
    cataloguing.

### Voice

-   As a traveller, I can record a voice note without network access.
-   As a traveller, I can see the original transcript and a separate
    translation.
-   As a traveller, I can correct a transcript without losing the
    recording.

### Journal and book

-   As a traveller, I can ask the app to draft a daily journal from my
    photos, notes, route and weather.
-   As a traveller, I can review and edit every generated entry.
-   As a traveller, I can export a printable PDF and a complete
    machine-readable archive.

## Appendix B --- Suggested first engineering tickets

1.  Create Flutter workspace and CI for iOS/Android release builds.
2.  Define domain entities and SQLite schema/migrations.
3.  Implement typed native bridge contracts.
4.  Build iOS native location recorder spike.
5.  Build Android foreground location service spike.
6.  Add persistent native-to-Dart location event ingestion.
7.  Implement manual journey state machine.
8.  Implement photo permission and metadata ingestion.
9.  Implement audio capture and durable file handling.
10. Integrate Whisper.cpp on both platforms.
11. Implement model manifest and verified downloader.
12. Integrate llama.cpp text generation behind `AiRuntime`.
13. Implement persistent AI job queue and resource policy.
14. Add weather adapter and cache.
15. Implement PDF/HTML/GPX/KML/JSON/ZIP export.
16. Run low-end device acceptance suite and lock support floors.
