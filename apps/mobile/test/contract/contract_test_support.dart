// Helpers shared by the data contract tests.
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:journey_journal/core/archive/contract.dart';
import 'package:journey_journal/core/archive/journey_archive.dart';
import 'package:sqlite3/sqlite3.dart' as s3;

/// Repository root, from the mobile package (where `flutter test` runs).
final String repoRoot = Directory.current.uri.resolve('../../').toFilePath();

String repoPath(String relative) => '$repoRoot$relative';

String get canonicalSchemaSql =>
    File(repoPath('database/schema/schema_v1.sql')).readAsStringSync();

/// An in-memory SQLite database created from the canonical schema, the way
/// Studio or any other reader would create it.
s3.Database openCanonicalDatabase() {
  final db = s3.sqlite3.openInMemory()
    ..execute('PRAGMA foreign_keys = ON')
    ..execute(canonicalSchemaSql);
  return db;
}

/// Inserts every table of [archive] into a canonical database and checks the
/// columns match the canonical schema exactly.
///
/// Follows the contract's import rule: one transaction with deferred foreign
/// key checks, so row order inside a table does not matter (transcripts can
/// reference other transcripts).
s3.Database importIntoCanonicalDatabase(JourneyArchive archive) {
  final db = openCanonicalDatabase()
    ..execute('BEGIN')
    ..execute('PRAGMA defer_foreign_keys = ON');
  for (final name in contractTables) {
    final table = archive.tables[name]!;
    final expected = [
      for (final r in db.select('PRAGMA table_info($name)')) r['name'] as String,
    ];
    if (table.columns.join(',') != expected.join(',')) {
      throw StateError('Columns of $name in archive ${table.columns} '
          'do not match the canonical schema $expected');
    }
    final stmt = db.prepare('INSERT INTO $name (${table.columns.join(', ')}) '
        'VALUES (${List.filled(table.columns.length, '?').join(', ')})');
    for (final row in table.rows) {
      stmt.execute(row);
    }
    stmt.close();
  }
  db.execute('COMMIT');
  final fkProblems = db.select('PRAGMA foreign_key_check');
  if (fkProblems.isNotEmpty) {
    throw StateError('Foreign key problems: ${fkProblems.rows}');
  }
  return db;
}

/// Inserts one row into the app database with plain SQL.
Future<void> insertRow(
  DatabaseConnectionUser db,
  String table,
  Map<String, Object?> row,
) {
  final columns = row.keys.toList();
  return db.customInsert(
    'INSERT INTO $table (${columns.join(', ')}) '
    'VALUES (${List.filled(columns.length, '?').join(', ')})',
    variables: [for (final c in columns) Variable(row[c])],
  );
}
