cmake_minimum_required(VERSION 3.22)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
  message(FATAL_ERROR
    "In-source builds are not allowed. Use scripts/build-studio.sh or "
    "cmake -S apps/studio -B <dir outside the repository>.")
endif()

project(JourneyJournalStudio VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.8 REQUIRED COMPONENTS Core Gui Widgets Quick QuickWidgets Test)
qt_standard_project_setup(REQUIRES 6.8)

# UI-independent application core (Studio doc section 4).
add_library(studio_core STATIC
  src/core/StudioInfo.h
  src/core/StudioInfo.cpp)
target_include_directories(studio_core PUBLIC src)
target_link_libraries(studio_core PUBLIC Qt6::Core)
target_compile_definitions(studio_core PRIVATE
  JJ_STUDIO_VERSION="${PROJECT_VERSION}")

qt_add_executable(JourneyJournalStudio
  src/main.cpp
  src/ui/MainWindow.h
  src/ui/MainWindow.cpp)

qt_add_qml_module(JourneyJournalStudio
  URI JourneyJournal.Studio
  VERSION 1.0
  QML_FILES qml/CanvasPlaceholder.qml)

set_target_properties(JourneyJournalStudio PROPERTIES
  MACOSX_BUNDLE TRUE
  MACOSX_BUNDLE_GUI_IDENTIFIER com.journeyjournal.studio
  MACOSX_BUNDLE_BUNDLE_NAME "Journey Journal Studio"
  MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
  MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION}
  WIN32_EXECUTABLE TRUE)

target_link_libraries(JourneyJournalStudio PRIVATE
  studio_core Qt6::Widgets Qt6::Quick Qt6::QuickWidgets)

enable_testing()
qt_add_executable(tst_studio_core tests/tst_studio_core.cpp)
set_target_properties(tst_studio_core PROPERTIES MACOSX_BUNDLE FALSE WIN32_EXECUTABLE FALSE)
target_link_libraries(tst_studio_core PRIVATE studio_core Qt6::Test)
add_test(NAME tst_studio_core COMMAND tst_studio_core)
