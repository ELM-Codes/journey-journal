#include <QApplication>

#include "core/StudioInfo.h"
#include "ui/MainWindow.h"

int main(int argc, char *argv[]) {
  QApplication app(argc, argv);
  QApplication::setApplicationName(jj::studio::StudioInfo::applicationName());
  QApplication::setApplicationVersion(jj::studio::StudioInfo::version());
  QApplication::setOrganizationDomain("journeyjournal.com");

  jj::studio::MainWindow window;
  window.show();
  return QApplication::exec();
}
