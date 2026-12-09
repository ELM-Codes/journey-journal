#include "core/StudioInfo.h"

namespace jj::studio {

QString StudioInfo::applicationName() {
  return QStringLiteral("Journey Journal Studio");
}

QString StudioInfo::version() { return QStringLiteral(JJ_STUDIO_VERSION); }

}  // namespace jj::studio
