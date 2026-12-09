// The archive reader must reject archives that break the contract.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journey_journal/core/archive/journey_archive.dart';

import 'contract_test_support.dart';

/// Rewrites one file of the short_trip golden archive.
Uint8List _tamper(String name, Uint8List Function(Uint8List) change, {bool drop = false}) {
  final bytes = File(repoPath('test/fixtures/archives/short_trip.jjarchive')).readAsBytesSync();
  final input = ZipDecoder().decodeBytes(bytes);
  final out = Archive();
  for (final f in input.files) {
    if (f.name == name && drop) continue;
    final data = f.readBytes()!;
    out.add(ArchiveFile.bytes(f.name, f.name == name ? change(data) : data));
  }
  return ZipEncoder().encodeBytes(out);
}

Uint8List _editManifest(void Function(Map<String, Object?> m) edit) =>
    _tamper('manifest.json', (b) {
      final m = (jsonDecode(utf8.decode(b)) as Map).cast<String, Object?>();
      edit(m);
      return Uint8List.fromList(utf8.encode(jsonEncode(m)));
    });

Matcher _rejects(String fragment) => throwsA(isA<ArchiveFormatException>().having(
    (e) => e.problems.join('\n'), 'problems', contains(fragment)));

void main() {
  test('accepts the unmodified golden archive', () {
    final bytes = _tamper('none', (b) => b);
    expect(JourneyArchive.decode(bytes).journeyIds, hasLength(1));
  });

  test('rejects a newer schema version', () {
    expect(() => JourneyArchive.decode(_editManifest((m) => m['schema_version'] = 2)),
        _rejects('schema_version 2 is not supported'));
  });

  test('rejects a newer format version', () {
    expect(() => JourneyArchive.decode(_editManifest((m) => m['format_version'] = 99)),
        _rejects('format_version 99 is not supported'));
  });

  test('rejects a modified table file', () {
    final bytes = _tamper('data/journeys.json',
        (b) => Uint8List.fromList(utf8.encode(utf8.decode(b).replaceFirst('Old Lyon', 'New Lyon'))));
    expect(() => JourneyArchive.decode(bytes), _rejects('Checksum mismatch for data/journeys.json'));
  });

  test('rejects modified media', () {
    final name = ZipDecoder()
        .decodeBytes(File(repoPath('test/fixtures/archives/short_trip.jjarchive')).readAsBytesSync())
        .files
        .firstWhere((f) => f.name.startsWith('media/photos/'))
        .name;
    final bytes = _tamper(name, (b) => Uint8List.fromList([...b, 0]));
    expect(() => JourneyArchive.decode(bytes), _rejects('Checksum mismatch for $name'));
  });

  test('rejects a missing table file', () {
    final bytes = _tamper('data/gps_points.json', (b) => b, drop: true);
    expect(() => JourneyArchive.decode(bytes), _rejects('Table file for gps_points'));
  });

  test('rejects files not listed in the manifest', () {
    final input = ZipDecoder().decodeBytes(
        File(repoPath('test/fixtures/archives/short_trip.jjarchive')).readAsBytesSync());
    final out = Archive();
    for (final f in input.files) {
      out.add(ArchiveFile.bytes(f.name, f.readBytes()!));
    }
    out.add(ArchiveFile.string('media/photos/extra.jpg', 'x'));
    expect(() => JourneyArchive.decode(ZipEncoder().encodeBytes(out)),
        _rejects('Unlisted file in archive: media/photos/extra.jpg'));
  });

  test('rejects data that is not a ZIP', () {
    expect(() => JourneyArchive.decode(Uint8List.fromList(utf8.encode('hello'))),
        _rejects('Not a readable ZIP file'));
  });
}
