import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import 'contract.dart';

/// Reads the bytes of a media file stored by the app, given the relative path
/// held in the database. Returns null if the file is missing.
typedef MediaReader = Future<Uint8List?> Function(String relativePath);

/// What to put in an archive besides the structured data.
class ArchiveExportOptions {
  const ArchiveExportOptions({
    this.includePhoto,
    this.includeThumbnails = true,
    this.includeAudio = true,
  });

  /// Decides per photo whether its original file is included. Null includes
  /// every photo that has a managed file.
  final bool Function(String photoId)? includePhoto;
  final bool includeThumbnails;
  final bool includeAudio;
}

/// Identifies the app that wrote an archive.
class ArchiveGenerator {
  const ArchiveGenerator({required this.app, required this.version});

  final String app;
  final String version;

  Map<String, Object?> toJson() => {'app': app, 'version': version};
}

/// Writes journey archives (docs/DATA_CONTRACT.md §6) from the app database.
class JourneyArchiveExporter {
  JourneyArchiveExporter(this.db);

  final AppDatabase db;

  /// Exports [journeyIds] with their related rows and selected media.
  ///
  /// [createdUtc] is recorded in the manifest (milliseconds since the epoch).
  Future<Uint8List> export({
    required List<String> journeyIds,
    required MediaReader readMedia,
    required ArchiveGenerator generator,
    required int createdUtc,
    ArchiveExportOptions options = const ArchiveExportOptions(),
  }) async {
    if (journeyIds.isEmpty) {
      throw ArgumentError.value(journeyIds, 'journeyIds', 'must not be empty');
    }
    final ids = [...journeyIds]..sort();
    final files = <String, Uint8List>{};
    final media = <Map<String, Object?>>[];
    final tables = <String, Map<String, Object?>>{};

    final voiceNoteIds = <String>[];
    for (final table in contractTables) {
      final columns = await _columns(table);
      final rows = await _rows(table, ids, voiceNoteIds);
      if (table == 'voice_notes') {
        voiceNoteIds.addAll(rows.map((r) => r['id']! as String));
      }

      for (final row in rows) {
        await _rewriteMediaPaths(table, row, readMedia, options, files, media);
      }

      final path = 'data/$table.json';
      final bytes = _encodeTable(table, columns, rows);
      files[path] = bytes;
      tables[table] = {
        'path': path,
        'row_count': rows.length,
        'sha256': _sha256(bytes),
      };
    }

    media.sort((a, b) => (a['path']! as String).compareTo(b['path']! as String));
    final manifest = <String, Object?>{
      'format': archiveFormatName,
      'format_version': archiveFormatVersion,
      'schema_version': contractSchemaVersion,
      'created_utc': createdUtc,
      'generator': generator.toJson(),
      'journey_ids': ids,
      'tables': tables,
      'media': media,
    };

    final archive = Archive()
      ..add(ArchiveFile.bytes('manifest.json', _prettyJson(manifest)));
    for (final name in files.keys.toList()..sort()) {
      archive.add(ArchiveFile.bytes(name, files[name]!));
    }
    return ZipEncoder().encodeBytes(
      archive,
      modified: DateTime.fromMillisecondsSinceEpoch(createdUtc, isUtc: true),
    );
  }

  Future<List<String>> _columns(String table) async {
    final info = await db.customSelect('PRAGMA table_info($table)').get();
    return [for (final r in info) r.read<String>('name')];
  }

  Future<List<Map<String, Object?>>> _rows(
    String table,
    List<String> journeyIds,
    List<String> voiceNoteIds,
  ) async {
    final String where;
    final List<String> args;
    switch (table) {
      case 'journeys':
        where = 'id IN (${_marks(journeyIds.length)})';
        args = journeyIds;
      case 'transcripts':
        if (voiceNoteIds.isEmpty) return [];
        where = 'voice_note_id IN (${_marks(voiceNoteIds.length)})';
        args = voiceNoteIds;
      default:
        where = 'journey_id IN (${_marks(journeyIds.length)})';
        args = journeyIds;
    }
    final result = await db
        .customSelect(
          'SELECT * FROM $table WHERE $where ORDER BY id',
          variables: [for (final a in args) Variable.withString(a)],
        )
        .get();
    return [for (final r in result) Map<String, Object?>.of(r.data)];
  }

  Future<void> _rewriteMediaPaths(
    String table,
    Map<String, Object?> row,
    MediaReader readMedia,
    ArchiveExportOptions options,
    Map<String, Uint8List> files,
    List<Map<String, Object?>> media,
  ) async {
    final columns = mediaPathColumns[table];
    if (columns == null) return;
    final id = row['id']! as String;

    for (final column in columns) {
      final source = row[column] as String?;
      row[column] = null;
      if (source == null) continue;

      final String role;
      final String folder;
      final String mediaType;
      final bool include;
      switch ((table, column)) {
        case ('photos', 'managed_file_path'):
          role = 'original';
          folder = 'photos';
          mediaType = row['media_type']! as String;
          include = options.includePhoto?.call(id) ?? true;
        case ('photos', 'thumbnail_path'):
          role = 'thumbnail';
          folder = 'thumbnails';
          mediaType = _mediaTypeFromPath(source);
          include = options.includeThumbnails;
        case ('voice_notes', 'audio_file_path'):
          role = 'audio';
          folder = 'audio';
          mediaType = row['media_type']! as String;
          include = options.includeAudio;
        default:
          throw StateError('Unknown media column $table.$column');
      }
      if (!include) continue;

      final bytes = await readMedia(source);
      if (bytes == null) continue;  // Missing on device: export without it.

      final path = 'media/$folder/$id${_extension(source)}';
      files[path] = bytes;
      row[column] = path;
      media.add({
        'path': path,
        'table': table,
        'row_id': id,
        'column': column,
        'role': role,
        'media_type': mediaType,
        'size_bytes': bytes.length,
        'sha256': _sha256(bytes),
      });
    }
  }

  /// One row per line, so archives are easy to inspect and diff.
  static Uint8List _encodeTable(
    String table,
    List<String> columns,
    List<Map<String, Object?>> rows,
  ) {
    final b = StringBuffer()
      ..write('{"table":${jsonEncode(table)},')
      ..write('"columns":${jsonEncode(columns)},')
      ..write('"rows":[');
    for (var i = 0; i < rows.length; i++) {
      b
        ..write(i == 0 ? '\n' : ',\n')
        ..write(jsonEncode([for (final c in columns) rows[i][c]]));
    }
    b.write(rows.isEmpty ? ']}\n' : '\n]}\n');
    return Uint8List.fromList(utf8.encode(b.toString()));
  }

  static Uint8List _prettyJson(Object value) => Uint8List.fromList(
    utf8.encode('${const JsonEncoder.withIndent('  ').convert(value)}\n'),
  );

  static String _sha256(List<int> bytes) => sha256.convert(bytes).toString();

  static String _marks(int n) => List.filled(n, '?').join(', ');

  static String _extension(String path) {
    final name = path.split('/').last;
    final dot = name.lastIndexOf('.');
    return dot <= 0 ? '' : name.substring(dot).toLowerCase();
  }

  static String _mediaTypeFromPath(String path) =>
      switch (_extension(path)) {
        '.jpg' || '.jpeg' => 'image/jpeg',
        '.png' => 'image/png',
        '.webp' => 'image/webp',
        '.heic' => 'image/heic',
        _ => 'application/octet-stream',
      };
}
