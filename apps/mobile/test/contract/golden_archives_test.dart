// WS1.5: golden archives in test/fixtures/archives/.
//
// The archives are produced by the app's exporter from the fixture journeys.
// This test fails if the exporter's output no longer matches a committed
// golden archive. After an intended change, regenerate them with:
//   flutter test --update-goldens test/contract/golden_archives_test.dart
import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journey_journal/core/archive/archive_exporter.dart';
import 'package:journey_journal/core/archive/contract.dart';
import 'package:journey_journal/core/archive/journey_archive.dart';
import 'package:journey_journal/core/database/app_database.dart';

import 'contract_test_support.dart';
import 'fixture_journeys.dart';

const _generator = ArchiveGenerator(app: 'journey-journal-mobile', version: 'fixture');

Future<JourneyArchive> _export(FixtureScenario s, FixtureMedia media) async {
  final db = AppDatabase(NativeDatabase.memory());
  try {
    final journeyId = await s.build(db, media);
    final bytes = await JourneyArchiveExporter(db).export(
      journeyIds: [journeyId],
      readMedia: media.read,
      generator: _generator,
      createdUtc: s.createdUtc,
      options: ArchiveExportOptions(
        // long_trip keeps only the first photo of each day (selected media).
        includePhoto: s.name == 'long_trip' ? (id) => _firstOfDay.contains(id) : null,
      ),
    );
    if (autoUpdateGoldenFiles) File(s.goldenPath).writeAsBytesSync(bytes);
    return JourneyArchive.decode(bytes);
  } finally {
    await db.close();
  }
}

final Set<String> _firstOfDay = {
  for (var d = 0; d < 7; d++) fixtureId('long_trip/$d/0/photo'),
};

/// Every file of an archive, decoded for comparison.
Map<String, Object?> _contents(JourneyArchive a) => {
  'manifest': a.manifest,
  for (final t in a.tables.values) 'data/${t.name}.json': {
    'columns': t.columns,
    'rows': t.rows,
  },
  for (final e in a.media.entries) e.key: base64Encode(e.value),
};

void main() {
  final media = FixtureMedia.load();

  for (final s in fixtureScenarios) {
    group(s.name, () {
      late JourneyArchive exported;
      setUpAll(() async => exported = await _export(s, media));

      test('matches the committed golden archive', () {
        final file = File(s.goldenPath);
        expect(file.existsSync(), isTrue,
            reason: 'Missing ${s.goldenPath}. Run flutter test --update-goldens.');
        final golden = JourneyArchive.decode(file.readAsBytesSync());
        expect(_contents(exported), _contents(golden),
            reason: 'Exporter output changed. If intended, regenerate goldens '
                'with flutter test --update-goldens and record the change in '
                'database/CHANGELOG.md.');
      });

      test('declares the current contract versions', () {
        expect(exported.manifest['format'], archiveFormatName);
        expect(exported.manifest['format_version'], archiveFormatVersion);
        expect(exported.schemaVersion, contractSchemaVersion);
      });

      test('loads into the canonical schema with valid foreign keys', () {
        final db = importIntoCanonicalDatabase(exported);
        addTearDown(db.close);
        expect(db.select('SELECT count(*) AS n FROM journeys').single['n'], 1);
      });

      test('uses only known provenance categories', () {
        for (final r in exported.tables['journal_entries']!.records) {
          final p = jsonDecode(r['provenance_json']! as String) as Map;
          for (final para in p['paragraphs'] as List) {
            expect(Provenance.all, contains((para as Map)['category']));
          }
        }
      });
    });
  }

  test('scenario coverage', () async {
    final a = {for (final s in fixtureScenarios) s.name: await _export(s, media)};
    int count(String s, String t) => a[s]!.tables[t]!.rows.length;
    Iterable<Object?> col(String s, String t, String c) =>
        a[s]!.tables[t]!.records.map((r) => r[c]);

    expect(count('long_trip', 'gps_points'), greaterThan(1000));
    expect(col('long_trip', 'photos', 'managed_file_path').whereType<String>(), hasLength(7));
    expect(col('missing_gps', 'photos', 'location_source').toSet(),
        {'EXIF', 'GPS_INTERPOLATED', 'TIME_ONLY', 'USER_CONFIRMED', 'NONE'});
    expect(col('missing_gps', 'weather_snapshots', 'id'), isEmpty);
    expect(col('timezone_crossing', 'photos', 'capture_utc_offset_minutes').toSet(), {0, 60});
    expect(col('timezone_crossing', 'transcripts', 'kind').toSet(),
        {'ORIGINAL', 'EDITED', 'TRANSLATION'});
  });
}
