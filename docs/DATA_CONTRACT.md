# Journey Journal — Shared Data Contract

**Contract schema version:** 1
**Archive format version:** 1
**Status:** v1, frozen at milestone M2 (changes follow section 9)
**Canonical schema:** [`database/schema/schema_v1.sql`](../database/schema/schema_v1.sql)
**Change log:** [`database/CHANGELOG.md`](../database/CHANGELOG.md)

This document defines what Journey Journal Mobile and Journey Journal Studio must agree on (mobile spec §11.4, Studio doc §5.1). The two apps share this contract, not code. If this document and `schema_v1.sql` disagree, the SQL file wins for structure, and this document wins for meaning; fix whichever is wrong.

------------------------------------------------------------------------

## 1. Scope

The contract covers:

- the seven core tables in `schema_v1.sql`: `journeys`, `gps_points`, `photos`, `voice_notes`, `transcripts`, `journal_entries`, `weather_snapshots`;
- identifiers, time, units and value conventions (sections 3–5);
- provenance labels (section 6);
- the journey archive format (sections 7–8);
- versioning and migration rules (section 9).

Not covered: mobile-only operational tables (AI job queue, model installations) and Studio-only tables (edit versions, RAW pairs, editorial decisions, page layouts). Those live in each app's own database, never in archives, and must not change the meaning of contract tables.

## 2. Versions

| Version | Where it is recorded | Changes when |
|---|---|---|
| **Contract schema version** | `schema_vN.sql` file name and header; `schema_version` in archive manifests | A contract table, column, constraint or value meaning changes |
| **Archive format version** | `format_version` in archive manifests | The archive layout or manifest structure changes |
| **App database version** | Drift `schemaVersion` (mobile), Studio's own migration number | Either app changes its own database, including app-only tables |

These are independent. Mobile can move to app database version 5 while still on contract schema version 1.

## 3. Identifiers

- Every row has an `id`: a UUID in lowercase canonical form, 36 characters (`xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`).
- New ids should be **UUID version 7** (time-ordered, good for index locality). Readers must accept any UUID version; fixture data uses version 4.
- An id is created once and never reused or changed, including when a row is copied to another device or app. Importing the same archive twice therefore finds the same ids (see section 8).
- References between rows use ids only, never file paths, row numbers or platform asset identifiers.
- `photos.external_asset_id` is the platform's own identifier (PhotoKit local identifier, MediaStore URI). It is only meaningful on the device that wrote it. Other devices keep it but must not rely on it.

## 4. Time and dates

| Kind | Columns | Representation |
|---|---|---|
| Instant | `*_utc`, `created_at`, `updated_at` | INTEGER, milliseconds since 1970-01-01T00:00:00Z. Never local time |
| Local offset at an instant | `capture_utc_offset_minutes`, `utc_offset_minutes` | INTEGER minutes east of UTC (Paris in summer = 120, New York in winter = −300). Range −720 to 840 |
| Time zone | `start_timezone_id`, `end_timezone_id` | IANA identifier (`Europe/Paris`), never an abbreviation or offset |
| Local calendar date | `journal_entries.date_local` | TEXT `YYYY-MM-DD` in the journey's local time at that moment |

Rules:

- Store the offset that applied at the moment the photo or note was taken. Do not recompute it later from the journey's time zone; a journey can cross zones and daylight-saving changes (see the `timezone_crossing` golden archive).
- `NULL` offset means unknown. Display such items in the journey's start time zone and mark the time as approximate.
- `photos.capture_utc` is `NULL` when no capture time is known at all. Such a photo cannot be matched by time; its `location_source` is `NONE` unless the user places it.

## 5. Values and units

| Topic | Rule |
|---|---|
| Enums | TEXT in `UPPER_SNAKE_CASE`. The allowed values are the `CHECK` lists in `schema_v1.sql` |
| Booleans | INTEGER `0` or `1`. `NULL` only where the column allows "unknown" (`gps_points.is_mock`) |
| JSON columns | `*_json`, TEXT holding valid JSON (enforced by `json_valid`). Structures are defined below or in the column notes |
| Coordinates | WGS 84 decimal degrees, REAL. Latitude −90..90, longitude −180..180 |
| Distances, altitude, accuracy | metres (`_m`) |
| Speed | metres per second (`_mps`) |
| Course | degrees clockwise from true north, 0 ≤ value < 360 |
| Paths | `*_path` columns: relative POSIX paths (`photos/<id>.jpg`), never absolute. On a device they are relative to the app's media folder; in an archive they are relative to the archive root (section 7.4) |
| Media types | `media_type` columns hold IANA media types (`image/jpeg`, `audio/mp4`) |
| Checksums | `content_sha256` columns: lowercase hex SHA-256 of the file contents (64 characters) |
| Languages | BCP 47 tags (`fr`, `en`, `pt-BR`) |

Database rules:

- All contract tables are `STRICT`. Writers must store the declared type.
- Every connection must run `PRAGMA foreign_keys = ON`.

### 5.1 Column notes

| Column | Meaning |
|---|---|
| `journeys.status` | Journey state machine (mobile spec §6.1). `IDLE` is the absence of a journey and is never stored |
| `journeys.end_utc` | `NULL` while the journey is not finished |
| `gps_points.quality_flags` | Bit mask: 1 `LOW_ACCURACY`, 2 `OUTLIER_REJECTED`, 4 `DUPLICATE`, 8 `STALE_FIX`, 16 `GAP_BEFORE` (first point after a recording gap). Poor points are kept and flagged, never silently dropped (mobile spec §6.3). Unknown bits must be preserved |
| `gps_points.source` | `GNSS` raw satellite fix, `FUSED` platform fused location, `IMPORTED` from GPX/KML etc., `CORRECTED` edited by the user or a correction step |
| `photos.exif_*` | Exactly what the photo file says. Never filled by matching |
| `photos.matched_*` | Location used for display. Equal to EXIF when `location_source` is `EXIF` |
| `photos.location_source` | `EXIF`, `GPS_INTERPOLATED` (from the track; `location_confidence` < 1), `TIME_ONLY` (matched to the journey by time only; `matched_*` is `NULL`), `USER_CONFIRMED`, `NONE`. A time-only match must never be shown as an exact position (mobile spec §7.3) |
| `photos.metadata_json` | JSON object with any further camera metadata. Keys are free-form and readers ignore unknown keys |
| `transcripts.kind` | `ORIGINAL` speech-to-text output, `EDITED` user-corrected text, `TRANSLATION`. `derived_from_id` points to the transcript it was made from. The `ORIGINAL` is never overwritten (mobile spec §8.2) |
| `transcripts.segments_json` | JSON array of `{"start_ms", "end_ms", "text"}` objects, optional `"confidence"` (0..1). Times relative to the start of the recording |
| `transcripts.model_*`, `journal_entries.model_*` | Model id and revision from the model manifest. `NULL` when written by the user |
| `journal_entries.date_local` | `NULL` for entries about the whole journey (overview, summary) |
| `journal_entries.provenance_json` | See section 6 |
| `weather_snapshots.data_json` | JSON object: `units` (object), plus any of `temperature`, `apparent_temperature`, `precipitation`, `wind_speed`, `wind_direction`, `cloud_cover`, `relative_humidity`, `weather_code` (WMO code), `sunrise_utc`, `sunset_utc` |
| `weather_snapshots.is_reanalysis_estimate` | `1` for model/reanalysis data. The UI must label it as an estimate (mobile spec §9.1) |

## 6. Provenance

Categories (mobile spec §10.2):

| Category | Meaning |
|---|---|
| `USER_AUTHORED` | Written by the user |
| `DEVICE_METADATA` | From device or file metadata (EXIF, timestamps) |
| `GPS_DERIVED` | Computed from the GPS track (distances, places on the route) |
| `WEATHER_PROVIDER` | From a weather provider |
| `AI_INFERENCE` | Generated by a model and not yet confirmed by the user |
| `USER_CONFIRMED_AI` | Generated by a model and accepted or edited by the user |

`journal_entries.provenance_json` structure, version 1:

```json
{
  "version": 1,
  "paragraphs": [
    {
      "category": "AI_INFERENCE",
      "evidence": [
        { "table": "transcripts", "id": "6777ea2d-aa58-4134-ac10-5f56cb4a028a" },
        { "table": "photos", "id": "32d7b95d-bc8d-44d9-9ffc-037ffc29f2b8" }
      ]
    }
  ]
}
```

- `paragraphs[i]` describes paragraph *i* of `body`, where paragraphs are separated by a blank line (`\n\n`).
- `evidence` lists the rows the paragraph is based on. `table` is a contract table name. Evidence may point to rows not included in the archive; readers must tolerate that.
- Readers must ignore unknown keys. Adding keys is not a breaking change; changing the meaning of `version` 1 keys is.

## 7. Archive format, version 1

A journey archive moves one or more journeys between devices and apps (phone → Studio in the first release). It is the ZIP export of mobile spec §13.

### 7.1 File

- A standard ZIP file. Recommended extension: **`.jjarchive`**.
- Entries are compressed with deflate or stored. Names are UTF-8 with `/` separators.
- No encryption inside the ZIP in version 1.

### 7.2 Layout

```text
manifest.json
data/journeys.json
data/gps_points.json
data/photos.json
data/voice_notes.json
data/transcripts.json
data/journal_entries.json
data/weather_snapshots.json
media/photos/<photo-id>.<ext>          original photo files (selected only)
media/thumbnails/<photo-id>.<ext>      thumbnails
media/audio/<voice-note-id>.<ext>      voice recordings
```

Every contract table has a data file, even when it has no rows. An archive must not contain any file that is not listed in the manifest.

### 7.3 Manifest

```json
{
  "format": "journey-journal-archive",
  "format_version": 1,
  "schema_version": 1,
  "created_utc": 1806256800000,
  "generator": { "app": "journey-journal-mobile", "version": "1.0.0" },
  "journey_ids": ["cea2b0c0-070b-45fc-9b9f-a6ce69b6e69d"],
  "tables": {
    "journeys": { "path": "data/journeys.json", "row_count": 1, "sha256": "…" }
  },
  "media": [
    {
      "path": "media/photos/32d7b95d-bc8d-44d9-9ffc-037ffc29f2b8.jpg",
      "table": "photos",
      "row_id": "32d7b95d-bc8d-44d9-9ffc-037ffc29f2b8",
      "column": "managed_file_path",
      "role": "original",
      "media_type": "image/jpeg",
      "size_bytes": 948,
      "sha256": "…"
    }
  ]
}
```

| Field | Rule |
|---|---|
| `format` | Always `journey-journal-archive` |
| `format_version` | Archive format version (section 2) |
| `schema_version` | Contract schema version of the data files |
| `created_utc` | When the archive was written, milliseconds UTC |
| `generator` | App name and version that wrote it. Informational only |
| `journey_ids` | The journeys exported. Must equal the ids in `data/journeys.json` |
| `tables` | One entry per contract table: file path, number of rows, SHA-256 of the file |
| `media` | One entry per media file: path, the row and column that reference it, `role` (`original`, `thumbnail`, `audio`), media type, size and SHA-256 |

### 7.4 Table files

```json
{"table":"transcripts","columns":["id","voice_note_id",...],"rows":[
["07974331-…","88c8e2e1-…","ORIGINAL",null,"es",...],
["6777ea2d-…","88c8e2e1-…","TRANSLATION","b41f4baf-…","en",...]
]}
```

- `columns` lists the table's columns in schema order. In version 1 it must equal the columns of `schema_v1.sql` exactly.
- Each row is an array of values in `columns` order: JSON numbers for INTEGER and REAL, strings for TEXT, `null` for NULL. `*_json` columns stay strings (JSON inside a string), so the value is stored exactly as in the database.
- Writers put one row per line and sort rows by `id`. Readers must not depend on row order.
- Media path columns (`photos.managed_file_path`, `photos.thumbnail_path`, `voice_notes.audio_file_path`) hold the archive path of the included file, or `NULL` when the file is not in the archive. The row itself is always included; only the media is optional.

### 7.5 What an export contains

For the selected journeys:

- the `journeys` rows, and every `gps_points`, `photos`, `voice_notes`, `journal_entries` and `weather_snapshots` row with that `journey_id`;
- every `transcripts` row of the included voice notes;
- the media the user chose to include (mobile spec §13.3). Photos and recordings the user excluded are never added, and their path columns are `NULL`. A media file missing on the device is exported as `NULL` too, never as an empty file.

## 8. Import rules

An importer (Studio, or mobile importing an archive):

1. Reads `manifest.json` first. Rejects the archive, without importing anything, if `format` is unknown or if `format_version` or `schema_version` is **newer** than it supports. Never silently drops data it does not understand.
2. Verifies every table and media checksum, row count and media reference, and rejects archives with unlisted files.
3. Imports **all tables in one transaction** with `PRAGMA defer_foreign_keys = ON`. Row order inside and between tables is then irrelevant (transcripts reference other transcripts).
4. Maps the archive's media paths to its own storage and rewrites the path columns.
5. Treats ids as stable: when a row with the same id already exists, the importer updates it or asks the user. It never creates a second copy with a new id.
6. If `schema_version` is **older** than the current version, migrates the data to the current version during import (section 9), using the migration steps in `database/migrations/`.

The mobile app's reader in `apps/mobile/lib/core/archive/journey_archive.dart` implements checks 1–2 and is the reference for Studio's importer.

## 9. Versioning and migration rules

**Compatible changes** keep the contract schema version and archive format version:

- adding a key to a JSON column structure whose readers ignore unknown keys;
- adding new bits to `quality_flags` (readers preserve unknown bits);
- documentation fixes that do not change meaning.

**Breaking changes** need a new contract schema version N+1:

- adding, removing or renaming a table or column;
- changing a type, nullability, constraint or default;
- adding, removing or renaming an enum value;
- changing units, time representation or the meaning of a value.

Adding an enum value is breaking because older readers would reject or misread it.

Changing the archive layout or manifest structure needs a new archive format version.

**Procedure for a contract schema change:**

1. Copy `schema_vN.sql` to `schema_vN+1.sql` and edit the copy. Never edit a released schema file.
2. Add `database/migrations/vN_to_vN+1.sql`: SQL that turns a vN database into vN+1 without losing data. Data that cannot be carried over must be stated in the change log.
3. Update this document and add an entry to `database/CHANGELOG.md`.
4. Point `scripts/sync-contract-schema.sh` and the Drift include at the new file, add a Drift migration step, and bump the mobile Drift `schemaVersion`.
5. Bump `contractSchemaVersion` in `apps/mobile/lib/core/archive/contract.dart`.
6. Keep the vN golden archives and add vN+1 goldens. Importers must keep reading every released version.
7. Studio reads both versions before the change ships in mobile.

Readers support every released version from 1 up to their own. Writers always write the newest version they support.

## 10. Tests and golden archives

| Check | Where | Runs in |
|---|---|---|
| Drift copy of the schema is byte-identical to `schema_v1.sql` | `scripts/sync-contract-schema.sh --check`, `test/contract/schema_contract_test.dart` | CI `mobile-test` |
| Drift creates the same tables, columns, constraints and indexes as `schema_v1.sql` | `apps/mobile/test/contract/schema_contract_test.dart` | CI `mobile-test` |
| Generated Drift code is up to date | `build_runner` followed by the clean-tree check | CI `mobile-test` |
| Golden archives match the exporter, validate, and load into the canonical schema | `apps/mobile/test/contract/golden_archives_test.dart` | CI `mobile-test` |
| The reader rejects tampered or newer archives | `apps/mobile/test/contract/archive_validation_test.dart` | CI `mobile-test` |
| Qt's SQLite accepts `schema_v1.sql` and its constraints | `apps/studio/tests/tst_contract_schema.cpp` | CI `studio` |

Golden archives live in [`test/fixtures/archives/`](../test/fixtures/archives/README.md). They are produced by the mobile app's exporter, and Studio uses them for its import tests (Studio S1).
