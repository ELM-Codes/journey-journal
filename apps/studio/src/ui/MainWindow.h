#pragma once

#include <QMainWindow>

namespace jj::studio {

// Qt Widgets shell: menus, dockable panels and a central Qt Quick surface.
class MainWindow : public QMainWindow {
  Q_OBJECT

 public:
  explicit MainWindow(QWidget *parent = nullptr);
};

}  // namespace jj::studio
