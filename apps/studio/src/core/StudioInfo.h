#pragma once

#include <QString>

namespace jj::studio {

// Application metadata. Lives in the UI-independent core so it can be
// tested without a GUI.
struct StudioInfo {
  static QString applicationName();
  static QString version();
};

}  // namespace jj::studio
