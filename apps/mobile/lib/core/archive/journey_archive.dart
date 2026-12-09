import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';

import 'contract.dart';

/// Thrown when an archive does not follow docs/DATA_CONTRACT.md.
class ArchiveFormatException implements Exception {
  ArchiveFormatException(this.problems);

  final List<String> problems;

  @override
  String toString() =>
      'ArchiveFormatException:\n${problems.map((p) => '  - $p').join('\n')}';
}

/// One table of an archive: column names plus rows in that column order.
class ArchiveTable {
  ArchiveTable(this.name, this.columns, this.rows);

  final String name;
  final List<String> columns;
  final List<List<Object?>> rows;

  Iterable<Map<String, Object?>> get records =>
      rows.map((r) => {for (var i = 0; i < columns.length; i++) columns[i]: r[i]});
}

/// A decoded and fully validated journey archive.
class JourneyArchive {
  JourneyArchive._(this.manifest, this.tables, this.media);

  final Map<String, Object?> manifest;
  final Map<String, ArchiveTable> tables;

  /// Media files by archive path.
  final Map<String, Uint8List> media;

  int get schemaVersion => manifest['schema_version']! as int;
  List<String> get journeyIds =>
      (manifest['journey_ids']! as List).cast<String>();

  /// Decodes [bytes] and checks the manifest, checksums, row counts and media
  /// references. Throws [ArchiveFormatException] listing every problem found.
  static JourneyArchive decode(Uint8List bytes) {
    final problems = <String>[];
    final Archive zip;
    try {
      zip = ZipDecoder().decodeBytes(bytes, verify: true);
    } on Object catch (e) {
      throw ArchiveFormatException(['Not a readable ZIP file: $e']);
    }
    final entries = <String, Uint8List>{
      for (final f in zip.files)
        if (f.isFile) f.name: f.readBytes() ?? Uint8List(0),
    };
    final seen = <String>{'manifest.json'};

    final manifestBytes = entries['manifest.json'];
    if (manifestBytes == null) {
      throw ArchiveFormatException(['manifest.json is missing']);
    }
    final Map<String, Object?> manifest;
    try {
      manifest = (jsonDecode(utf8.decode(manifestBytes)) as Map)
          .cast<String, Object?>();
    } on Object catch (e) {
      throw ArchiveFormatException(['manifest.json is not a JSON object: $e']);
    }

    // Versions first: an unknown version must be rejected, not half-read.
    if (manifest['format'] != archiveFormatName) {
      throw ArchiveFormatException(
          ['format is ${manifest['format']}, expected $archiveFormatName']);
    }
    final formatVersion = manifest['format_version'];
    if (formatVersion is! int || formatVersion > archiveFormatVersion) {
      throw ArchiveFormatException([
        'format_version $formatVersion is not supported '
            '(this reader supports up to $archiveFormatVersion)',
      ]);
    }
    final schemaVersion = manifest['schema_version'];
    if (schemaVersion is! int || schemaVersion > contractSchemaVersion) {
      throw ArchiveFormatException([
        'schema_version $schemaVersion is not supported '
            '(this reader supports up to $contractSchemaVersion)',
      ]);
    }

    // Tables
    final tables = <String, ArchiveTable>{};
    final tableIndex = manifest['tables'];
    if (tableIndex is! Map) {
      throw ArchiveFormatException(['manifest.tables is missing']);
    }
    for (final name in contractTables) {
      final info = tableIndex[name];
      if (info is! Map) {
        problems.add('manifest.tables.$name is missing');
        continue;
      }
      final path = info['path'];
      final data = path is String ? entries[path] : null;
      if (data == null) {
        problems.add('Table file for $name ($path) is missing');
        continue;
      }
      seen.add(path as String);
      if (_sha256(data) != info['sha256']) {
        problems.add('Checksum mismatch for $path');
      }
      final table = _parseTable(name, path, data, problems);
      if (table == null) continue;
      if (table.rows.length != info['row_count']) {
        problems.add('$path has ${table.rows.length} rows, '
            'manifest says ${info['row_count']}');
      }
      tables[name] = table;
    }
    for (final name in tableIndex.keys) {
      if (!contractTables.contains(name)) {
        problems.add('Unknown table in manifest: $name');
      }
    }

    // Media
    final media = <String, Uint8List>{};
    final listedPaths = <String>{};
    final mediaIndex = manifest['media'];
    if (mediaIndex is! List) {
      problems.add('manifest.media is missing');
    } else {
      for (final m in mediaIndex.whereType<Map>()) {
        final path = m['path'];
        final data = path is String ? entries[path] : null;
        if (data == null) {
          problems.add('Media file $path is missing');
          continue;
        }
        path as String;
        seen.add(path);
        listedPaths.add(path);
        if (data.length != m['size_bytes']) {
          problems.add('Size mismatch for $path');
        }
        if (_sha256(data) != m['sha256']) {
          problems.add('Checksum mismatch for $path');
        }
        final table = tables[m['table']];
        final column = m['column'];
        final row = table?.records
            .where((r) => r['id'] == m['row_id'])
            .firstOrNull;
        if (row == null || row[column] != path) {
          problems.add('Media $path is not referenced by '
              '${m['table']}.${m['column']} of row ${m['row_id']}');
        }
        media[path] = data;
      }
    }
    // Every media path in the data must be listed in the manifest.
    mediaPathColumns.forEach((tableName, columns) {
      for (final r in tables[tableName]?.records ?? const <Map<String, Object?>>[]) {
        for (final c in columns) {
          final p = r[c];
          if (p != null && !listedPaths.contains(p)) {
            problems.add('$tableName.$c of row ${r['id']} points to $p, '
                'which is not in manifest.media');
          }
        }
      }
    });

    // Journeys
    final journeyIds = manifest['journey_ids'];
    final tableJourneyIds =
        tables['journeys']?.records.map((r) => r['id']).toSet() ?? {};
    if (journeyIds is! List || journeyIds.isEmpty) {
      problems.add('manifest.journey_ids is missing or empty');
    } else if (!(journeyIds.toSet().length == tableJourneyIds.length &&
        tableJourneyIds.containsAll(journeyIds))) {
      problems.add('manifest.journey_ids does not match the journeys table');
    }

    for (final name in entries.keys) {
      if (!seen.contains(name)) {
        problems.add('Unlisted file in archive: $name');
      }
    }

    if (problems.isNotEmpty) throw ArchiveFormatException(problems);
    return JourneyArchive._(manifest, tables, media);
  }

  static ArchiveTable? _parseTable(
    String name,
    String path,
    Uint8List data,
    List<String> problems,
  ) {
    try {
      final json = (jsonDecode(utf8.decode(data)) as Map).cast<String, Object?>();
      if (json['table'] != name) {
        problems.add('$path declares table ${json['table']}, expected $name');
      }
      final columns = (json['columns']! as List).cast<String>();
      if (columns.isEmpty || columns.toSet().length != columns.length) {
        problems.add('$path has empty or duplicate column names');
      }
      final rows = <List<Object?>>[];
      for (final r in json['rows']! as List) {
        final row = (r as List).cast<Object?>();
        if (row.length != columns.length) {
          problems.add('$path has a row with ${row.length} values, '
              'expected ${columns.length}');
        }
        rows.add(row);
      }
      return ArchiveTable(name, columns, rows);
    } on Object catch (e) {
      problems.add('$path is not a valid table file: $e');
      return null;
    }
  }

  static String _sha256(List<int> bytes) => sha256.convert(bytes).toString();
}
