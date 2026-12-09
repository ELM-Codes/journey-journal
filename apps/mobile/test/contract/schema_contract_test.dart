// WS1.4: the Drift database must match the canonical contract schema.
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journey_journal/core/archive/contract.dart';
import 'package:journey_journal/core/database/app_database.dart';

import 'contract_test_support.dart';

typedef _Query = Future<List<Map<String, Object?>>> Function(String sql);

/// Structure of every contract table and index, as reported by SQLite.
Future<Map<String, Object?>> _describe(_Query q) async {
  String norm(Object? sql) => (sql as String)
      .replaceAll('"', '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\s*([(),])\s*'), r'$1')
      .trim();

  final out = <String, Object?>{};
  for (final t in contractTables) {
    final list = await q("SELECT * FROM pragma_table_list WHERE name = '$t'");
    final master = await q("SELECT sql FROM sqlite_master WHERE type = 'table' AND name = '$t'");
    final indexes = <String, Object?>{};
    for (final i in await q('PRAGMA index_list($t)')) {
      final name = i['name']! as String;
      indexes[name] = {
        'unique': i['unique'],
        'origin': i['origin'],
        'partial': i['partial'],
        'columns': [for (final c in await q('PRAGMA index_info($name)')) c['name']],
      };
    }
    out[t] = {
      'strict': list.isEmpty ? null : list.single['strict'],
      'without_rowid': list.isEmpty ? null : list.single['wr'],
      'sql': master.isEmpty ? null : norm(master.single['sql']),
      'columns': await q('PRAGMA table_info($t)'),
      'foreign_keys': await q('PRAGMA foreign_key_list($t)'),
      'indexes': indexes,
    };
  }
  final named = await q("SELECT name, sql FROM sqlite_master WHERE type = 'index' "
      "AND sql IS NOT NULL ORDER BY name");
  out['index_sql'] = {for (final r in named) r['name']: norm(r['sql'])};
  return out;
}

void main() {
  test('Drift copy of the schema is identical to the canonical file', () {
    final canonical = File(repoPath('database/schema/schema_v1.sql')).readAsStringSync();
    final drift = File('lib/core/database/contract_v1.drift').readAsStringSync();
    expect(drift, canonical,
        reason: 'Run scripts/sync-contract-schema.sh and rebuild Drift code.');
  });

  test('Drift creates the same tables, columns, constraints and indexes', () async {
    final app = AppDatabase(NativeDatabase.memory());
    addTearDown(app.close);
    final canonical = openCanonicalDatabase();
    addTearDown(canonical.close);

    final fromDrift = await _describe(
        (sql) async => [for (final r in await app.customSelect(sql).get()) r.data]);
    final fromCanonical = await _describe(
        (sql) async => [for (final r in canonical.select(sql)) Map.of(r)]);

    expect(fromDrift, fromCanonical);
    for (final t in contractTables) {
      expect((fromCanonical[t]! as Map)['strict'], 1, reason: '$t must be STRICT');
    }
  });

  test('Drift database has no tables outside the contract yet', () async {
    final app = AppDatabase(NativeDatabase.memory());
    addTearDown(app.close);
    final rows = await app
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table' "
            "AND name NOT LIKE 'sqlite_%' ORDER BY name")
        .get();
    expect([for (final r in rows) r.read<String>('name')],
        [...contractTables]..sort());
  });

  test('Foreign keys are enforced in the app database', () async {
    final app = AppDatabase(NativeDatabase.memory());
    addTearDown(app.close);
    await expectLater(
      insertRow(app, 'gps_points', {
        'id': fixtureIdForTest,
        'journey_id': '00000000-0000-4000-8000-000000000000',
        'timestamp_utc': 0,
        'latitude': 0.0,
        'longitude': 0.0,
        'source': 'GNSS',
      }),
      throwsA(isA<SqliteException>()),
    );
  });
}

const fixtureIdForTest = '11111111-1111-4111-8111-111111111111';
