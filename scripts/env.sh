# Shared settings for build scripts. Source this file; do not run it.
#
# Everything is built outside the source tree (mobile spec 4.4, Studio doc 4.1).
# Override any of these in your shell before running a script.

case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) JJ_IS_WINDOWS=1 ;;
  *) JJ_IS_WINDOWS=0 ;;
esac

# Absolute path; on Windows use C:/style paths that native tools understand.
jj_abspath() {
  if [[ "$JJ_IS_WINDOWS" == 1 ]]; then (cd "$1" && pwd -W); else (cd "$1" && pwd); fi
}

JJ_REPO_ROOT="$(jj_abspath "$(dirname "${BASH_SOURCE[0]}")/..")"
export JJ_REPO_ROOT

# External build root: a sibling of the repository by default.
: "${JJ_BUILD_ROOT:=$(jj_abspath "$JJ_REPO_ROOT/..")/journey-journal-build}"
export JJ_BUILD_ROOT

# Qt install prefix used for Studio (the folder containing bin/, lib/, ...).
if [[ -z "${JJ_QT_PREFIX:-}" ]]; then
  case "$(uname -s)" in
    Darwin) JJ_QT_PREFIX="$HOME/Qt/6.10.0/macos" ;;
    *) JJ_QT_PREFIX="" ;;  # CI and Windows pass it explicitly
  esac
fi
export JJ_QT_PREFIX

# Use Ninja when available, otherwise CMake's default generator. On Windows,
# keep CMake's default (Visual Studio), which finds MSVC without extra setup.
if [[ -z "${CMAKE_GENERATOR:-}" && "$JJ_IS_WINDOWS" == 0 ]] && command -v ninja >/dev/null 2>&1; then
  export CMAKE_GENERATOR=Ninja
fi

# Use ccache for C/C++ when available.
JJ_CMAKE_LAUNCHER_ARGS=()
if command -v ccache >/dev/null 2>&1; then
  JJ_CMAKE_LAUNCHER_ARGS=(-DCMAKE_C_COMPILER_LAUNCHER=ccache -DCMAKE_CXX_COMPILER_LAUNCHER=ccache)
fi

jj_build_type() {
  case "${1:-Debug}" in
    Debug|debug) echo Debug ;;
    Release|release) echo Release ;;
    *) echo "Unknown build type: $1 (use Debug or Release)" >&2; return 1 ;;
  esac
}

jj_lower() { echo "$1" | tr '[:upper:]' '[:lower:]'; }
