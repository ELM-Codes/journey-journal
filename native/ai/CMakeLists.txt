cmake_minimum_required(VERSION 3.22)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
  message(FATAL_ERROR
    "In-source builds are not allowed. Use scripts/build-native-ai.sh or "
    "cmake -S native/ai -B <dir outside the repository>.")
endif()

project(JourneyJournalAI VERSION 0.1.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Stable C ABI used by Dart FFI (mobile spec 4.2, 5.5).
# whisper.cpp, llama.cpp and the vision runtime are added in Phase 0.
add_library(jj_ai STATIC common/src/jj_ai.cpp)
target_include_directories(jj_ai PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/common/include>)
target_compile_definitions(jj_ai PRIVATE JJ_AI_VERSION="${PROJECT_VERSION}")

include(CTest)
if(BUILD_TESTING)
  add_executable(jj_ai_smoke_test tests/smoke_test.c)
  target_link_libraries(jj_ai_smoke_test PRIVATE jj_ai)
  add_test(NAME jj_ai_smoke_test COMMAND jj_ai_smoke_test)
endif()
