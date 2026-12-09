-- Journey Journal shared data contract
-- Canonical SQLite schema, contract schema version 1
--
-- This file is the single source of truth for the core journey entities
-- shared by Journey Journal Mobile and Journey Journal Studio.
-- Rules and column meanings: docs/DATA_CONTRACT.md
--
-- Conventions (details in docs/DATA_CONTRACT.md)
--   ids        TEXT, lowercase canonical UUID (36 characters)
--   *_utc      INTEGER, milliseconds since the Unix epoch, UTC
--   *_at       INTEGER, milliseconds since the Unix epoch, UTC
--   date_local TEXT, YYYY-MM-DD in the journey's local time zone
--   enums      TEXT, UPPER_SNAKE_CASE values listed in CHECK constraints
--   booleans   INTEGER, 0 or 1
--   *_json     TEXT holding valid JSON
--   *_path     TEXT, relative POSIX path (never absolute)
--
-- Every table is STRICT. Readers and writers must enable foreign keys
-- (PRAGMA foreign_keys = ON) on every connection.
--
-- Do not edit apps/mobile/lib/core/database/contract_v1.drift by hand. It is
-- a copy of this file made by scripts/sync-contract-schema.sh, and CI fails
-- if the two differ.

CREATE TABLE journeys (
  id                TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  title             TEXT    NOT NULL,
  description       TEXT,
  start_utc         INTEGER NOT NULL,
  end_utc           INTEGER CHECK (end_utc IS NULL OR end_utc >= start_utc),
  start_timezone_id TEXT    NOT NULL,
  end_timezone_id   TEXT,
  status            TEXT    NOT NULL CHECK (status IN (
                      'CANDIDATE', 'RECORDING', 'PAUSE_SUGGESTED', 'PAUSED',
                      'STOP_SUGGESTED', 'COMPLETED')),
  recording_profile TEXT    NOT NULL CHECK (recording_profile IN (
                      'POWER_SAVING', 'BALANCED', 'DETAILED', 'CUSTOM')),
  created_at        INTEGER NOT NULL,
  updated_at        INTEGER NOT NULL
) STRICT;

CREATE TABLE gps_points (
  id                    TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  journey_id            TEXT    NOT NULL REFERENCES journeys (id) ON DELETE CASCADE,
  timestamp_utc         INTEGER NOT NULL,
  latitude              REAL    NOT NULL CHECK (latitude BETWEEN -90 AND 90),
  longitude             REAL    NOT NULL CHECK (longitude BETWEEN -180 AND 180),
  horizontal_accuracy_m REAL    CHECK (horizontal_accuracy_m IS NULL OR horizontal_accuracy_m >= 0),
  altitude_m            REAL,
  vertical_accuracy_m   REAL    CHECK (vertical_accuracy_m IS NULL OR vertical_accuracy_m >= 0),
  speed_mps             REAL    CHECK (speed_mps IS NULL OR speed_mps >= 0),
  course_degrees        REAL    CHECK (course_degrees IS NULL OR (course_degrees >= 0 AND course_degrees < 360)),
  source                TEXT    NOT NULL CHECK (source IN (
                          'GNSS', 'FUSED', 'IMPORTED', 'CORRECTED')),
  is_mock               INTEGER CHECK (is_mock IS NULL OR is_mock IN (0, 1)),
  recording_profile     TEXT    CHECK (recording_profile IS NULL OR recording_profile IN (
                          'POWER_SAVING', 'BALANCED', 'DETAILED', 'CUSTOM')),
  quality_flags         INTEGER NOT NULL DEFAULT 0 CHECK (quality_flags >= 0)
) STRICT;

CREATE INDEX gps_points_journey_time ON gps_points (journey_id, timestamp_utc);

CREATE TABLE photos (
  id                         TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  journey_id                 TEXT    REFERENCES journeys (id) ON DELETE SET NULL,
  external_asset_id          TEXT,
  managed_file_path          TEXT,
  thumbnail_path             TEXT,
  media_type                 TEXT    NOT NULL,
  width_px                   INTEGER CHECK (width_px IS NULL OR width_px > 0),
  height_px                  INTEGER CHECK (height_px IS NULL OR height_px > 0),
  orientation                INTEGER CHECK (orientation IS NULL OR orientation BETWEEN 1 AND 8),
  file_size_bytes            INTEGER CHECK (file_size_bytes IS NULL OR file_size_bytes >= 0),
  content_sha256             TEXT    CHECK (content_sha256 IS NULL OR length(content_sha256) = 64),
  capture_utc                INTEGER,
  capture_utc_offset_minutes INTEGER CHECK (capture_utc_offset_minutes IS NULL OR
                               capture_utc_offset_minutes BETWEEN -720 AND 840),
  exif_latitude              REAL    CHECK (exif_latitude IS NULL OR exif_latitude BETWEEN -90 AND 90),
  exif_longitude             REAL    CHECK (exif_longitude IS NULL OR exif_longitude BETWEEN -180 AND 180),
  exif_altitude_m            REAL,
  matched_latitude           REAL    CHECK (matched_latitude IS NULL OR matched_latitude BETWEEN -90 AND 90),
  matched_longitude          REAL    CHECK (matched_longitude IS NULL OR matched_longitude BETWEEN -180 AND 180),
  location_source            TEXT    NOT NULL CHECK (location_source IN (
                               'EXIF', 'GPS_INTERPOLATED', 'TIME_ONLY', 'USER_CONFIRMED', 'NONE')),
  location_confidence        REAL    CHECK (location_confidence IS NULL OR location_confidence BETWEEN 0 AND 1),
  imported_utc               INTEGER NOT NULL,
  metadata_json              TEXT    CHECK (metadata_json IS NULL OR json_valid(metadata_json))
) STRICT;

CREATE INDEX photos_capture_time ON photos (capture_utc);
CREATE INDEX photos_journey ON photos (journey_id);

CREATE TABLE voice_notes (
  id                 TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  journey_id         TEXT    REFERENCES journeys (id) ON DELETE SET NULL,
  title              TEXT,
  audio_file_path    TEXT,
  media_type         TEXT    NOT NULL,
  content_sha256     TEXT    CHECK (content_sha256 IS NULL OR length(content_sha256) = 64),
  start_utc          INTEGER NOT NULL,
  end_utc            INTEGER NOT NULL CHECK (end_utc >= start_utc),
  utc_offset_minutes INTEGER CHECK (utc_offset_minutes IS NULL OR utc_offset_minutes BETWEEN -720 AND 840),
  latitude           REAL    CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
  longitude          REAL    CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180),
  status             TEXT    NOT NULL CHECK (status IN (
                       'RECORDING', 'RECORDED', 'TRANSCRIBED', 'TRANSCRIPTION_FAILED'))
) STRICT;

CREATE INDEX voice_notes_journey_time ON voice_notes (journey_id, start_utc);

CREATE TABLE transcripts (
  id              TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  voice_note_id   TEXT    NOT NULL REFERENCES voice_notes (id) ON DELETE CASCADE,
  kind            TEXT    NOT NULL CHECK (kind IN ('ORIGINAL', 'EDITED', 'TRANSLATION')),
  derived_from_id TEXT    REFERENCES transcripts (id) ON DELETE SET NULL,
  language        TEXT    NOT NULL,
  text            TEXT    NOT NULL,
  segments_json   TEXT    CHECK (segments_json IS NULL OR json_valid(segments_json)),
  model_id        TEXT,
  model_revision  TEXT,
  created_at      INTEGER NOT NULL
) STRICT;

CREATE INDEX transcripts_voice_note ON transcripts (voice_note_id);

CREATE TABLE journal_entries (
  id              TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  journey_id      TEXT    NOT NULL REFERENCES journeys (id) ON DELETE CASCADE,
  date_local      TEXT    CHECK (date_local IS NULL OR date_local GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'),
  language        TEXT    NOT NULL,
  title           TEXT,
  body            TEXT    NOT NULL,
  status          TEXT    NOT NULL CHECK (status IN ('DRAFT', 'REVIEWED', 'FINAL')),
  provenance_json TEXT    CHECK (provenance_json IS NULL OR json_valid(provenance_json)),
  model_id        TEXT,
  model_revision  TEXT,
  created_at      INTEGER NOT NULL,
  updated_at      INTEGER NOT NULL
) STRICT;

CREATE INDEX journal_entries_journey_date ON journal_entries (journey_id, date_local);

CREATE TABLE weather_snapshots (
  id                     TEXT    NOT NULL PRIMARY KEY CHECK (length(id) = 36),
  journey_id             TEXT    NOT NULL REFERENCES journeys (id) ON DELETE CASCADE,
  timestamp_utc          INTEGER NOT NULL,
  latitude               REAL    NOT NULL CHECK (latitude BETWEEN -90 AND 90),
  longitude              REAL    NOT NULL CHECK (longitude BETWEEN -180 AND 180),
  provider               TEXT    NOT NULL,
  provider_model         TEXT,
  is_reanalysis_estimate INTEGER NOT NULL CHECK (is_reanalysis_estimate IN (0, 1)),
  retrieved_utc          INTEGER NOT NULL,
  data_json              TEXT    NOT NULL CHECK (json_valid(data_json))
) STRICT;

CREATE INDEX weather_snapshots_journey_time ON weather_snapshots (journey_id, timestamp_utc);
