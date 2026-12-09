#include <QtTest>

#include "core/StudioInfo.h"

using jj::studio::StudioInfo;

class TestStudioCore : public QObject {
  Q_OBJECT

 private slots:
  void hasName() { QVERIFY(!StudioInfo::applicationName().isEmpty()); }
  void hasVersion() { QVERIFY(!StudioInfo::version().isEmpty()); }
};

QTEST_GUILESS_MAIN(TestStudioCore)
#include "tst_studio_core.moc"
