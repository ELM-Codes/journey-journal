/// Constants of the shared journey data contract (docs/DATA_CONTRACT.md).
library;

/// Version of `database/schema/schema_v1.sql`.
const int contractSchemaVersion = 1;

/// Version of the archive layout and manifest (docs/DATA_CONTRACT.md §6).
const int archiveFormatVersion = 1;

/// Value of `format` in every archive manifest.
const String archiveFormatName = 'journey-journal-archive';

/// Recommended file extension. The file itself is a standard ZIP.
const String archiveFileExtension = '.jjarchive';

/// Contract tables in dependency order: a table only references tables that
/// come before it. Importers insert in this order.
const List<String> contractTables = [
  'journeys',
  'gps_points',
  'photos',
  'voice_notes',
  'transcripts',
  'journal_entries',
  'weather_snapshots',
];

/// Columns holding relative media paths. In an archive they hold the path of
/// the media file inside the archive, or NULL when the media is not included.
const Map<String, List<String>> mediaPathColumns = {
  'photos': ['managed_file_path', 'thumbnail_path'],
  'voice_notes': ['audio_file_path'],
};

/// Bits of `gps_points.quality_flags`.
abstract final class GpsQualityFlags {
  static const int lowAccuracy = 1;
  static const int outlierRejected = 2;
  static const int duplicate = 4;
  static const int staleFix = 8;
  static const int gapBefore = 16;
}

/// Provenance categories (mobile spec §10.2).
abstract final class Provenance {
  static const String userAuthored = 'USER_AUTHORED';
  static const String deviceMetadata = 'DEVICE_METADATA';
  static const String gpsDerived = 'GPS_DERIVED';
  static const String weatherProvider = 'WEATHER_PROVIDER';
  static const String aiInference = 'AI_INFERENCE';
  static const String userConfirmedAi = 'USER_CONFIRMED_AI';

  static const List<String> all = [
    userAuthored,
    deviceMetadata,
    gpsDerived,
    weatherProvider,
    aiInference,
    userConfirmedAi,
  ];
}
