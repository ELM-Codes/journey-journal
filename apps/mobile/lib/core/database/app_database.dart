import 'package:drift/drift.dart';

part 'app_database.g.dart';

/// The mobile app's local database.
///
/// The shared journey tables come from `contract_v1.drift`, a copy of the
/// canonical schema in `database/schema/schema_v1.sql` (see
/// docs/DATA_CONTRACT.md). Mobile-only tables (job queue, model installations)
/// will be added in their own files later.
@DriftDatabase(include: {'contract_v1.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Drift schema version of the mobile database. This is separate from the
  /// contract schema version, which is recorded in archives.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      // Required by the data contract on every connection.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
