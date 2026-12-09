// Deterministic fixture journeys for the golden archives (project plan WS1.5).
//
// Every value is computed with integer arithmetic or + - * / on doubles, so
// the data is identical on every platform. Do not use sin/cos/random here.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:journey_journal/core/archive/contract.dart';
import 'package:journey_journal/core/database/app_database.dart';

import 'contract_test_support.dart';

/// Media used by all fixtures (test/fixtures/media/).
class FixtureMedia {
  FixtureMedia._(this.jpeg, this.m4a);

  factory FixtureMedia.load() => FixtureMedia._(
    File(repoPath('test/fixtures/media/photo_32x24.jpg')).readAsBytesSync(),
    File(repoPath('test/fixtures/media/voice_note_1s.m4a')).readAsBytesSync(),
  );

  final Uint8List jpeg;
  final Uint8List m4a;

  /// Device paths look like `photos/<id>.jpg`, `thumbnails/<id>.jpg` and
  /// `audio/<id>.m4a`, relative to the app's media folder.
  Future<Uint8List?> read(String relativePath) async {
    if (relativePath.startsWith('audio/')) return m4a;
    if (relativePath.startsWith('photos/') ||
        relativePath.startsWith('thumbnails/')) {
      return jpeg;
    }
    return null;
  }
}

/// A fixture scenario: fills an app database with one journey.
class FixtureScenario {
  const FixtureScenario(this.name, this.description, this.createdUtc, this.build);

  final String name;
  final String description;

  /// Value recorded as `created_utc` in the archive manifest.
  final int createdUtc;
  final Future<String> Function(AppDatabase db, FixtureMedia media) build;

  String get goldenPath => repoPath('test/fixtures/archives/$name$archiveFileExtension');
}

final List<FixtureScenario> fixtureScenarios = [
  FixtureScenario(
    'short_trip',
    'Two-hour walk in Lyon: complete data, all media included',
    utc(2027, 5, 15, 18, 0),
    _shortTrip,
  ),
  FixtureScenario(
    'long_trip',
    'Seven-day Alpine road trip: many GPS points, selected photo originals only',
    utc(2027, 7, 8, 9, 0),
    _longTrip,
  ),
  FixtureScenario(
    'missing_gps',
    'Kyoto day with a GPS gap: interpolated, time-only and unknown photo locations',
    utc(2027, 10, 10, 12, 0),
    _missingGps,
  ),
  FixtureScenario(
    'timezone_crossing',
    'Seville to Lisbon: crosses Spain/Portugal and the 2027 DST change',
    utc(2027, 3, 28, 18, 0),
    _timezoneCrossing,
  ),
];

// --- Building blocks --------------------------------------------------------

int utc(int y, int mo, int d, [int h = 0, int mi = 0, int s = 0]) =>
    DateTime.utc(y, mo, d, h, mi, s).millisecondsSinceEpoch;

const int _minute = 60 * 1000;

/// Deterministic UUID (version 4 layout) derived from a name.
String fixtureId(String name) {
  final b = sha256.convert(utf8.encode('journey-journal-fixture/$name')).bytes.sublist(0, 16);
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-'
      '${h.substring(16, 20)}-${h.substring(20)}';
}

/// Deterministic integer in [0, n) derived from a name.
int _hashInt(String name, int n) {
  final b = sha256.convert(utf8.encode(name)).bytes;
  return ((b[0] << 16) | (b[1] << 8) | b[2]) % n;
}

double _round(double v, int decimals) {
  var f = 1.0;
  for (var i = 0; i < decimals; i++) {
    f *= 10;
  }
  return (v * f).round() / f;
}

class _Point {
  const _Point(this.lat, this.lon);
  final double lat;
  final double lon;
}

/// Position along a polyline at fraction [t] (0..1) of its waypoints.
_Point _along(List<_Point> wps, double t) {
  final segs = wps.length - 1;
  final x = t * segs;
  var i = x.floor();
  if (i >= segs) i = segs - 1;
  final f = x - i;
  final a = wps[i];
  final b = wps[i + 1];
  return _Point(a.lat + (b.lat - a.lat) * f, a.lon + (b.lon - a.lon) * f);
}

/// Inserts GPS points every [step] ms from [from] to [to] along [wps].
Future<List<int>> _track(
  AppDatabase db,
  String key,
  String journeyId,
  List<_Point> wps, {
  required int from,
  required int to,
  required int step,
  required String profile,
  int firstFlags = 0,
  double baseAccuracy = 5,
}) async {
  final times = <int>[];
  final n = (to - from) ~/ step;
  for (var i = 0; i <= n; i++) {
    final t = from + i * step;
    final p = _along(wps, n == 0 ? 0 : i / n);
    final jitter = (_hashInt('$key/$i/j', 21) - 10) / 1000000.0;
    final acc = baseAccuracy + _hashInt('$key/$i/a', 60) / 10.0;
    await insertRow(db, 'gps_points', {
      'id': fixtureId('$key/gps/$i'),
      'journey_id': journeyId,
      'timestamp_utc': t,
      'latitude': _round(p.lat + jitter, 6),
      'longitude': _round(p.lon - jitter, 6),
      'horizontal_accuracy_m': _round(acc, 1),
      'altitude_m': _round(150.0 + _hashInt('$key/$i/h', 400), 1),
      'vertical_accuracy_m': _round(acc * 1.5, 1),
      'speed_mps': _round(_hashInt('$key/$i/s', 150) / 10.0, 1),
      'course_degrees': _hashInt('$key/$i/c', 360).toDouble(),
      'source': 'GNSS',
      'is_mock': 0,
      'recording_profile': profile,
      'quality_flags': i == 0 ? firstFlags : 0,
    });
    times.add(t);
  }
  return times;
}

Future<String> _journey(
  AppDatabase db,
  String key, {
  required String title,
  required int start,
  required int end,
  required String startTz,
  String? endTz,
  required String profile,
  String? description,
}) async {
  final id = fixtureId('$key/journey');
  await insertRow(db, 'journeys', {
    'id': id,
    'title': title,
    'description': description,
    'start_utc': start,
    'end_utc': end,
    'start_timezone_id': startTz,
    'end_timezone_id': endTz ?? startTz,
    'status': 'COMPLETED',
    'recording_profile': profile,
    'created_at': start,
    'updated_at': end + 30 * _minute,
  });
  return id;
}

Future<String> _photo(
  AppDatabase db,
  FixtureMedia media,
  String key,
  String journeyId, {
  required int? capture,
  required int? offsetMinutes,
  _Point? exif,
  _Point? matched,
  required String locationSource,
  double? confidence,
  bool managedFile = true,
  bool thumbnail = true,
}) async {
  final id = fixtureId('$key/photo');
  await insertRow(db, 'photos', {
    'id': id,
    'journey_id': journeyId,
    'external_asset_id': 'fixture-asset-${id.substring(0, 8)}',
    'managed_file_path': managedFile ? 'photos/$id.jpg' : null,
    'thumbnail_path': thumbnail ? 'thumbnails/$id.jpg' : null,
    'media_type': 'image/jpeg',
    'width_px': 32,
    'height_px': 24,
    'orientation': 1,
    'file_size_bytes': media.jpeg.length,
    'content_sha256': sha256.convert(media.jpeg).toString(),
    'capture_utc': capture,
    'capture_utc_offset_minutes': offsetMinutes,
    'exif_latitude': exif?.lat,
    'exif_longitude': exif?.lon,
    'exif_altitude_m': exif == null ? null : 180.0,
    'matched_latitude': (matched ?? exif)?.lat,
    'matched_longitude': (matched ?? exif)?.lon,
    'location_source': locationSource,
    'location_confidence': confidence,
    'imported_utc': (capture ?? utc(2027, 1, 1)) + 5 * _minute,
    'metadata_json': jsonEncode({'camera_model': 'Fixture Camera', 'iso': 100}),
  });
  return id;
}

Future<String> _voiceNote(
  AppDatabase db,
  String key,
  String journeyId, {
  required int start,
  required int offsetMinutes,
  _Point? at,
  String status = 'TRANSCRIBED',
  String? title,
}) async {
  final id = fixtureId('$key/voice');
  await insertRow(db, 'voice_notes', {
    'id': id,
    'journey_id': journeyId,
    'title': title,
    'audio_file_path': 'audio/$id.m4a',
    'media_type': 'audio/mp4',
    'content_sha256': null,
    'start_utc': start,
    'end_utc': start + 1000,
    'utc_offset_minutes': offsetMinutes,
    'latitude': at?.lat,
    'longitude': at?.lon,
    'status': status,
  });
  return id;
}

Future<String> _transcript(
  AppDatabase db,
  String key,
  String voiceNoteId, {
  required String kind,
  required String language,
  required String text,
  String? derivedFrom,
  required int createdAt,
  bool byModel = true,
}) async {
  final id = fixtureId('$key/transcript');
  await insertRow(db, 'transcripts', {
    'id': id,
    'voice_note_id': voiceNoteId,
    'kind': kind,
    'derived_from_id': derivedFrom,
    'language': language,
    'text': text,
    'segments_json': kind == 'ORIGINAL'
        ? jsonEncode([
            {'start_ms': 0, 'end_ms': 1000, 'text': text},
          ])
        : null,
    'model_id': byModel
        ? (kind == 'TRANSLATION' ? 'text.qwen.2b' : 'asr.whisper.small')
        : null,
    'model_revision': byModel ? 'fixture-rev-1' : null,
    'created_at': createdAt,
  });
  return id;
}

Future<void> _entry(
  AppDatabase db,
  String key,
  String journeyId, {
  required String? dateLocal,
  required String body,
  required String status,
  required List<Map<String, Object?>> paragraphs,
  String language = 'en',
  String? title,
  bool byModel = true,
  required int at,
}) => insertRow(db, 'journal_entries', {
  'id': fixtureId('$key/entry'),
  'journey_id': journeyId,
  'date_local': dateLocal,
  'language': language,
  'title': title,
  'body': body,
  'status': status,
  'provenance_json': jsonEncode({'version': 1, 'paragraphs': paragraphs}),
  'model_id': byModel ? 'text.qwen.2b' : null,
  'model_revision': byModel ? 'fixture-rev-1' : null,
  'created_at': at,
  'updated_at': at + 10 * _minute,
});

Map<String, Object?> _para(String category, [List<(String, String)> evidence = const []]) => {
  'category': category,
  'evidence': [
    for (final (table, id) in evidence) {'table': table, 'id': id},
  ],
};

Future<void> _weather(
  AppDatabase db,
  String key,
  String journeyId, {
  required int at,
  required _Point p,
  required double temperatureC,
  required int weatherCode,
}) => insertRow(db, 'weather_snapshots', {
  'id': fixtureId('$key/weather'),
  'journey_id': journeyId,
  'timestamp_utc': at,
  'latitude': _round(p.lat, 4),
  'longitude': _round(p.lon, 4),
  'provider': 'open-meteo',
  'provider_model': 'era5',
  'is_reanalysis_estimate': 1,
  'retrieved_utc': at + 2 * 24 * 60 * _minute,
  'data_json': jsonEncode({
    'units': {'temperature': 'C', 'wind_speed': 'km/h', 'precipitation': 'mm'},
    'temperature': temperatureC,
    'apparent_temperature': _round(temperatureC - 1.5, 1),
    'precipitation': 0.0,
    'wind_speed': 12.0,
    'wind_direction': 270,
    'cloud_cover': 40,
    'relative_humidity': 55,
    'weather_code': weatherCode,
  }),
});

// --- Scenarios ---------------------------------------------------------------

/// Lyon, May 2027 (Europe/Paris, UTC+2). Everything present.
Future<String> _shortTrip(AppDatabase db, FixtureMedia media) async {
  const k = 'short_trip';
  const wps = [
    _Point(45.7623, 4.8221), // Fourvière
    _Point(45.7622, 4.8271), // Vieux Lyon
    _Point(45.7578, 4.8320), // Bellecour
    _Point(45.7640, 4.8357), // Presqu'île
  ];
  final start = utc(2027, 5, 15, 8, 0);
  final end = utc(2027, 5, 15, 10, 0);
  final j = await _journey(db, k,
      title: 'Old Lyon walk',
      description: 'Morning walk from Fourvière to the Presqu\'île.',
      start: start, end: end, startTz: 'Europe/Paris', profile: 'DETAILED');
  await _track(db, k, j, wps, from: start, to: end, step: _minute, profile: 'DETAILED');

  final photos = <String>[];
  for (var i = 0; i < 3; i++) {
    final t = start + (20 + 40 * i) * _minute;
    final p = _along(wps, (20 + 40 * i) / 120);
    photos.add(await _photo(db, media, '$k/$i', j,
        capture: t, offsetMinutes: 120,
        exif: _Point(_round(p.lat, 6), _round(p.lon, 6)),
        locationSource: 'EXIF', confidence: 1.0));
  }
  final v = await _voiceNote(db, '$k/0', j,
      start: start + 65 * _minute, offsetMinutes: 120,
      at: const _Point(45.7578, 4.832), title: 'Bellecour');
  final orig = await _transcript(db, '$k/0/fr', v,
      kind: 'ORIGINAL', language: 'fr',
      text: 'Place Bellecour, il fait beau et le marché est ouvert.',
      createdAt: start + 70 * _minute);
  final tr = await _transcript(db, '$k/0/en', v,
      kind: 'TRANSLATION', language: 'en', derivedFrom: orig,
      text: 'Place Bellecour, the weather is nice and the market is open.',
      createdAt: start + 71 * _minute);
  await _entry(db, k, j,
      dateLocal: '2027-05-15', status: 'DRAFT', title: 'A morning in Old Lyon',
      body: 'We started at Fourvière and walked down to Vieux Lyon.\n\n'
          'At Place Bellecour the weather was nice and the market was open.',
      paragraphs: [
        _para(Provenance.gpsDerived, [('journeys', j)]),
        _para(Provenance.aiInference, [('transcripts', tr), ('photos', photos[1])]),
      ],
      at: end + 60 * _minute);
  await _weather(db, '$k/0', j, at: start, p: wps.first, temperatureC: 17.5, weatherCode: 1);
  await _weather(db, '$k/1', j, at: end, p: wps.last, temperatureC: 21.0, weatherCode: 2);
  return j;
}

/// Seven days through the Alps, July 2027 (UTC+2 throughout).
Future<String> _longTrip(AppDatabase db, FixtureMedia media) async {
  const k = 'long_trip';
  const stops = [
    _Point(46.2044, 6.1432), // Geneva
    _Point(45.9237, 6.8694), // Chamonix
    _Point(45.7370, 7.3201), // Aosta
    _Point(46.0207, 7.7491), // Zermatt
    _Point(46.6863, 7.8632), // Interlaken
    _Point(47.0502, 8.3093), // Lucerne
    _Point(47.3769, 8.5417), // Zurich
    _Point(46.2044, 6.1432), // Geneva
  ];
  final start = utc(2027, 7, 1, 7, 0);
  final end = utc(2027, 7, 7, 13, 0);
  final j = await _journey(db, k,
      title: 'Alpine road trip', start: start, end: end,
      startTz: 'Europe/Zurich', profile: 'POWER_SAVING');

  for (var d = 0; d < 7; d++) {
    final dayStart = utc(2027, 7, 1 + d, 7, 0);
    final dayEnd = utc(2027, 7, 1 + d, 13, 0);
    final wps = [stops[d], stops[d + 1]];
    await _track(db, '$k/$d', j, wps,
        from: dayStart, to: dayEnd, step: 2 * _minute,
        profile: 'POWER_SAVING', baseAccuracy: 8,
        firstFlags: d == 0 ? 0 : GpsQualityFlags.gapBefore);
    final dayPhotos = <String>[];
    for (var i = 0; i < 4; i++) {
      final f = (1 + 2 * i) / 8;
      final p = _along(wps, f);
      dayPhotos.add(await _photo(db, media, '$k/$d/$i', j,
          capture: dayStart + (45 + 90 * i) * _minute, offsetMinutes: 120,
          exif: _Point(_round(p.lat, 6), _round(p.lon, 6)),
          locationSource: 'EXIF', confidence: 1.0));
    }
    final v = await _voiceNote(db, '$k/$d', j,
        start: dayEnd - 20 * _minute, offsetMinutes: 120, at: stops[d + 1]);
    final t = await _transcript(db, '$k/$d', v,
        kind: 'ORIGINAL', language: 'en',
        text: 'Day ${d + 1}: arrived after a long drive through the mountains.',
        createdAt: dayEnd);
    final date = '2027-07-0${1 + d}';
    await _entry(db, '$k/$d', j,
        dateLocal: date,
        status: const ['FINAL', 'REVIEWED', 'DRAFT'][d % 3],
        title: 'Day ${d + 1}',
        body: 'Day ${d + 1} of the road trip, six hours on mountain roads.',
        paragraphs: [
          _para(d % 3 == 2 ? Provenance.aiInference : Provenance.userConfirmedAi,
              [('transcripts', t), ('photos', dayPhotos.first)]),
        ],
        at: dayEnd + 3 * 60 * _minute);
    await _weather(db, '$k/$d/am', j, at: dayStart, p: stops[d],
        temperatureC: 14.0 + d, weatherCode: 1);
    await _weather(db, '$k/$d/pm', j, at: dayEnd, p: stops[d + 1],
        temperatureC: 22.0 + d / 2, weatherCode: d % 2 == 0 ? 2 : 61);
  }
  await _entry(db, '$k/overview', j,
      dateLocal: null, status: 'DRAFT', title: 'Trip overview',
      body: 'A week-long loop from Geneva through Chamonix, Aosta, Zermatt, '
          'Interlaken, Lucerne and Zurich.',
      paragraphs: [_para(Provenance.gpsDerived, [('journeys', j)])],
      at: end + 24 * 60 * _minute);
  return j;
}

/// Kyoto, October 2027 (Asia/Tokyo, UTC+9) with a three-hour GPS gap.
Future<String> _missingGps(AppDatabase db, FixtureMedia media) async {
  const k = 'missing_gps';
  const wps = [
    _Point(34.9671, 135.7727), // Fushimi Inari
    _Point(34.9949, 135.7850), // Kiyomizu-dera
    _Point(35.0037, 135.7788), // Gion
    _Point(35.0394, 135.7292), // Kinkaku-ji
  ];
  final start = utc(2027, 10, 10, 0, 0);
  final gapStart = utc(2027, 10, 10, 2, 0);
  final gapEnd = utc(2027, 10, 10, 5, 0);
  final end = utc(2027, 10, 10, 8, 0);
  final j = await _journey(db, k,
      title: 'Kyoto temples', start: start, end: end,
      startTz: 'Asia/Tokyo', profile: 'BALANCED');
  await _track(db, '$k/a', j, wps.sublist(0, 2),
      from: start, to: gapStart, step: 30 * 1000, profile: 'BALANCED');
  await _track(db, '$k/b', j, wps.sublist(2),
      from: gapEnd, to: end, step: 30 * 1000, profile: 'BALANCED',
      firstFlags: GpsQualityFlags.gapBefore);
  // Poor fixes are kept and flagged, never silently dropped.
  for (var i = 0; i < 3; i++) {
    await insertRow(db, 'gps_points', {
      'id': fixtureId('$k/poor/$i'),
      'journey_id': j,
      'timestamp_utc': gapEnd - (3 - i) * 5 * _minute,
      'latitude': 35.0012 + i / 1000,
      'longitude': 135.7801,
      'horizontal_accuracy_m': 80.0 + 35 * i,
      'altitude_m': null,
      'vertical_accuracy_m': null,
      'speed_mps': null,
      'course_degrees': null,
      'source': 'FUSED',
      'is_mock': null,
      'recording_profile': 'BALANCED',
      'quality_flags': i == 2
          ? GpsQualityFlags.lowAccuracy | GpsQualityFlags.outlierRejected
          : GpsQualityFlags.lowAccuracy,
    });
  }
  await _photo(db, media, '$k/exif', j,
      capture: start + 40 * _minute, offsetMinutes: 540,
      exif: const _Point(34.9671, 135.7727), locationSource: 'EXIF',
      confidence: 1.0, managedFile: false);
  await _photo(db, media, '$k/interp', j,
      capture: start + 90 * _minute, offsetMinutes: 540,
      matched: const _Point(34.9902, 135.783), locationSource: 'GPS_INTERPOLATED',
      confidence: 0.7, managedFile: false);
  await _photo(db, media, '$k/gap', j,
      capture: gapStart + 90 * _minute, offsetMinutes: 540,
      locationSource: 'TIME_ONLY', managedFile: false);
  await _photo(db, media, '$k/confirmed', j,
      capture: gapStart + 150 * _minute, offsetMinutes: 540,
      matched: const _Point(35.0037, 135.7788), locationSource: 'USER_CONFIRMED',
      confidence: 1.0, managedFile: false);
  await _photo(db, media, '$k/unknown', j,
      capture: null, offsetMinutes: null, locationSource: 'NONE',
      managedFile: false, thumbnail: false);
  await _voiceNote(db, k, j,
      start: gapStart + 30 * _minute, offsetMinutes: 540,
      status: 'TRANSCRIPTION_FAILED');
  await _entry(db, k, j,
      dateLocal: '2027-10-10', status: 'FINAL', byModel: false, language: 'en',
      body: 'Temples all day. The phone lost GPS inside the museum.',
      paragraphs: [_para(Provenance.userAuthored)],
      at: end + 2 * 60 * _minute);
  return j;
}

/// Seville to Lisbon, 27–28 March 2027. Spain is UTC+1. Portugal is UTC+0
/// until 01:00 UTC on 28 March, then UTC+1 (summer time).
Future<String> _timezoneCrossing(AppDatabase db, FixtureMedia media) async {
  const k = 'timezone_crossing';
  const day1 = [
    _Point(37.3891, -5.9845), // Seville
    _Point(37.2133, -7.4040), // Ayamonte (border)
    _Point(37.0194, -7.9304), // Faro
  ];
  const day2 = [
    _Point(37.0194, -7.9304), // Faro
    _Point(38.5714, -7.9135), // Évora
    _Point(38.7223, -9.1393), // Lisbon
  ];
  final start = utc(2027, 3, 27, 9, 0);
  final end = utc(2027, 3, 28, 13, 0);
  final j = await _journey(db, k,
      title: 'Seville to Lisbon', start: start, end: end,
      startTz: 'Europe/Madrid', endTz: 'Europe/Lisbon', profile: 'BALANCED');
  await _track(db, '$k/1', j, day1,
      from: start, to: utc(2027, 3, 27, 15, 0), step: _minute, profile: 'BALANCED');
  await _track(db, '$k/2', j, day2,
      from: utc(2027, 3, 28, 9, 0), to: end, step: _minute, profile: 'BALANCED',
      firstFlags: GpsQualityFlags.gapBefore);

  // (key, capture UTC, offset, where)
  final shots = <(String, int, int, _Point)>[
    ('seville', utc(2027, 3, 27, 9, 30), 60, day1[0]),
    ('border', utc(2027, 3, 27, 12, 0), 60, day1[1]),       // still in Spain
    ('faro', utc(2027, 3, 27, 15, 0), 0, day1[2]),          // Portugal, UTC+0
    ('dinner', utc(2027, 3, 27, 23, 45), 0, day1[2]),       // local 27 Mar 23:45
    ('night', utc(2027, 3, 28, 0, 30), 0, day1[2]),         // local 28 Mar 00:30
    ('evora', utc(2027, 3, 28, 11, 0), 60, day2[1]),        // after DST, UTC+1
    ('lisbon', utc(2027, 3, 28, 13, 0), 60, day2[2]),
  ];
  final ids = <String, String>{};
  for (final (key, t, off, p) in shots) {
    ids[key] = await _photo(db, media, '$k/$key', j,
        capture: t, offsetMinutes: off, exif: p,
        locationSource: 'EXIF', confidence: 1.0,
        managedFile: key == 'border' || key == 'lisbon');
  }
  final v = await _voiceNote(db, k, j,
      start: utc(2027, 3, 27, 12, 5), offsetMinutes: 60, at: day1[1],
      title: 'Crossing the Guadiana');
  final o = await _transcript(db, '$k/es', v,
      kind: 'ORIGINAL', language: 'es',
      text: 'Cruzamos el puente del Guadiana, ya estamos en Portugal.',
      createdAt: utc(2027, 3, 27, 20, 0));
  final e = await _transcript(db, '$k/es-edit', v,
      kind: 'EDITED', language: 'es', derivedFrom: o, byModel: false,
      text: 'Cruzamos el puente internacional del Guadiana: ya estamos en Portugal.',
      createdAt: utc(2027, 3, 27, 21, 0));
  final t = await _transcript(db, '$k/en', v,
      kind: 'TRANSLATION', language: 'en', derivedFrom: e,
      text: 'We crossed the international Guadiana bridge: we are in Portugal now.',
      createdAt: utc(2027, 3, 27, 21, 5));
  await _entry(db, '$k/1', j,
      dateLocal: '2027-03-27', status: 'REVIEWED', title: 'Into Portugal',
      body: 'From Seville to Faro, crossing the Guadiana into Portugal.',
      paragraphs: [_para(Provenance.userConfirmedAi, [('transcripts', t), ('photos', ids['border']!)])],
      at: utc(2027, 3, 28, 8, 0));
  await _entry(db, '$k/2', j,
      dateLocal: '2027-03-28', status: 'DRAFT', title: 'Évora and Lisbon',
      body: 'Clocks went forward overnight. Lunch in Évora, evening in Lisbon.',
      paragraphs: [_para(Provenance.aiInference, [('photos', ids['evora']!), ('photos', ids['lisbon']!)])],
      at: utc(2027, 3, 28, 20, 0));
  await _weather(db, '$k/1', j, at: start, p: day1[0], temperatureC: 19.0, weatherCode: 0);
  await _weather(db, '$k/2', j, at: end, p: day2[2], temperatureC: 17.0, weatherCode: 3);
  return j;
}
