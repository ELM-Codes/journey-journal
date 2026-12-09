# Data contract change log

Changes to the shared journey data contract ([docs/DATA_CONTRACT.md](../docs/DATA_CONTRACT.md)).
Each entry names the contract schema version and archive format version it applies to.

## Schema 1, archive format 1 — 9 December 2026

First version (project plan WS1, milestone M2).

- Tables: `journeys`, `gps_points`, `photos`, `voice_notes`, `transcripts`,
  `journal_entries`, `weather_snapshots`, from mobile spec §11.1.
- Differences from mobile spec §11.1, decided for v1:
  - Time stored as INTEGER milliseconds UTC; offsets as minutes
    (`capture_timezone_offset` became `capture_utc_offset_minutes`).
  - `transcripts.is_original` replaced by `kind` (`ORIGINAL`, `EDITED`,
    `TRANSLATION`) and `derived_from_id`.
  - Added from spec §6.3, §7.2, §8.1 and §9.1: `gps_points.is_mock`,
    `recording_profile`; `photos.media_type`, size, dimensions, orientation,
    `content_sha256`, `exif_altitude_m`, `imported_utc`; `voice_notes.title`,
    `media_type`, `content_sha256`, `utc_offset_minutes`;
    `weather_snapshots.retrieved_utc`.
  - `gps_points.quality_flags` is a bit mask.
- Archive format 1: ZIP with `manifest.json`, one JSON file per table, media
  under `media/`, SHA-256 checksums for every file.
- Golden archives: `short_trip`, `long_trip`, `missing_gps`,
  `timezone_crossing`.
