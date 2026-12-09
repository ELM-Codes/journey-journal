#include "ui/MainWindow.h"

#include <QDockWidget>
#include <QLabel>
#include <QMenuBar>
#include <QQuickWidget>
#include <QStatusBar>

#include "core/StudioInfo.h"

namespace jj::studio {

MainWindow::MainWindow(QWidget *parent) : QMainWindow(parent) {
  setWindowTitle(StudioInfo::applicationName());
  resize(1280, 800);

  auto *fileMenu = menuBar()->addMenu(tr("&File"));
  fileMenu->addAction(tr("&Quit"), QKeySequence::Quit, this, &QWidget::close);

  // Central surface: Qt Quick, as planned for the book canvas and timeline.
  auto *canvas = new QQuickWidget(this);
  canvas->setResizeMode(QQuickWidget::SizeRootObjectToView);
  canvas->loadFromModule("JourneyJournal.Studio", "CanvasPlaceholder");
  setCentralWidget(canvas);

  // Dockable panel placeholder (Photo Library, metadata, etc. later).
  auto *dock = new QDockWidget(tr("Library"), this);
  dock->setObjectName("LibraryDock");
  dock->setWidget(new QLabel(tr("No journeys imported yet."), dock));
  addDockWidget(Qt::LeftDockWidgetArea, dock);

  statusBar()->showMessage(tr("Version %1").arg(StudioInfo::version()));
}

}  // namespace jj::studio
