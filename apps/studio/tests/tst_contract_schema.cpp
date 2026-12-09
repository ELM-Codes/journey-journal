// The canonical contract schema (database/schema/schema_v1.sql) must work with
// Qt's SQLite driver, which Studio uses to store imported journeys.
#include <QFile>
#include <QRegularExpression>
#include <QSqlDatabase>
#include <QSqlError>
#include <QSqlQuery>
#include <QtTest>

namespace {

const QStringList kContractTables = {
    QStringLiteral("journeys"),        QStringLiteral("gps_points"),
    QStringLiteral("photos"),          QStringLiteral("voice_notes"),
    QStringLiteral("transcripts"),     QStringLiteral("journal_entries"),
    QStringLiteral("weather_snapshots")};

const QString kJourneyId = QStringLiteral("11111111-1111-4111-8111-111111111111");

// Splits the schema into statements. The schema contains no ';' inside
// strings or comments, which the contract file header requires.
QStringList statements(const QString &sql) {
  QString noComments;
  for (const QString &line : sql.split('\n')) {
    const auto dash = line.indexOf(QStringLiteral("--"));
    noComments += (dash >= 0 ? line.left(dash) : line) + '\n';
  }
  QStringList out;
  for (const QString &s : noComments.split(';')) {
    if (!s.trimmed().isEmpty()) out << s.trimmed();
  }
  return out;
}

bool exec(QSqlDatabase &db, const QString &sql) {
  QSqlQuery q(db);
  return q.exec(sql);
}

}  // namespace

class TestContractSchema : public QObject {
  Q_OBJECT

 private:
  QSqlDatabase db_;

  void insertJourney() {
    QVERIFY2(exec(db_, QStringLiteral(
                           "INSERT INTO journeys VALUES ('%1', 'Test', NULL, 0, NULL, "
                           "'Europe/Paris', NULL, 'RECORDING', 'BALANCED', 0, 0)")
                           .arg(kJourneyId)),
             qPrintable(db_.lastError().text()));
  }

 private slots:
  void init() {
    db_ = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), QStringLiteral("contract"));
    db_.setDatabaseName(QStringLiteral(":memory:"));
    QVERIFY2(db_.open(), qPrintable(db_.lastError().text()));
    QVERIFY(exec(db_, QStringLiteral("PRAGMA foreign_keys = ON")));

    QFile file(QStringLiteral(JJ_REPO_ROOT "/database/schema/schema_v1.sql"));
    QVERIFY2(file.open(QIODevice::ReadOnly), qPrintable(file.fileName()));
    const auto sql = QString::fromUtf8(file.readAll());
    for (const QString &statement : statements(sql)) {
      QSqlQuery q(db_);
      QVERIFY2(q.exec(statement),
               qPrintable(q.lastError().text() + "\n" + statement.left(80)));
    }
  }

  void cleanup() {
    db_.close();
    db_ = QSqlDatabase();
    QSqlDatabase::removeDatabase(QStringLiteral("contract"));
  }

  void createsAllTablesAsStrict() {
    QSqlQuery q(db_);
    QVERIFY(q.exec(QStringLiteral(
        "SELECT name, strict FROM pragma_table_list "
        "WHERE schema = 'main' AND name NOT LIKE 'sqlite_%' ORDER BY name")));
    QStringList names;
    while (q.next()) {
      names << q.value(0).toString();
      QCOMPARE(q.value(1).toInt(), 1);
    }
    auto expected = kContractTables;
    expected.sort();
    QCOMPARE(names, expected);
  }

  void acceptsValidRows() {
    insertJourney();
    QVERIFY2(exec(db_, QStringLiteral(
                           "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, "
                           "longitude, source) VALUES "
                           "('22222222-2222-4222-8222-222222222222', '%1', 0, 45.0, 4.0, 'GNSS')")
                           .arg(kJourneyId)),
             qPrintable(db_.lastError().text()));
  }

  void enforcesForeignKeys() {
    QVERIFY(!exec(db_, QStringLiteral(
                           "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, "
                           "longitude, source) VALUES ('22222222-2222-4222-8222-222222222222', "
                           "'00000000-0000-4000-8000-000000000000', 0, 45.0, 4.0, 'GNSS')")));
  }

  void enforcesChecks_data() {
    QTest::addColumn<QString>("sql");
    QTest::newRow("unknown enum value") << QStringLiteral(
        "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, longitude, source) "
        "VALUES ('22222222-2222-4222-8222-222222222222', '%1', 0, 45.0, 4.0, 'WIFI')");
    QTest::newRow("latitude out of range") << QStringLiteral(
        "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, longitude, source) "
        "VALUES ('22222222-2222-4222-8222-222222222222', '%1', 0, 91.0, 4.0, 'GNSS')");
    QTest::newRow("invalid JSON") << QStringLiteral(
        "INSERT INTO weather_snapshots VALUES ('33333333-3333-4333-8333-333333333333', '%1', "
        "0, 45.0, 4.0, 'open-meteo', NULL, 1, 0, '{not json')");
    QTest::newRow("STRICT type") << QStringLiteral(
        "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, longitude, source) "
        "VALUES ('22222222-2222-4222-8222-222222222222', '%1', 'noon', 45.0, 4.0, 'GNSS')");
    QTest::newRow("short id") << QStringLiteral(
        "INSERT INTO gps_points (id, journey_id, timestamp_utc, latitude, longitude, source) "
        "VALUES ('x', '%1', 0, 45.0, 4.0, 'GNSS')");
  }

  void enforcesChecks() {
    QFETCH(QString, sql);
    insertJourney();
    QVERIFY(!exec(db_, sql.arg(kJourneyId)));
  }
};

QTEST_GUILESS_MAIN(TestContractSchema)
#include "tst_contract_schema.moc"
