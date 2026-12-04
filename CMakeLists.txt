cmake_minimum_required(VERSION 3.20)
project(OrbisARM VERSION 0.1.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(orbisarm_a64_emitter INTERFACE)
target_include_directories(orbisarm_a64_emitter INTERFACE include)
target_compile_features(orbisarm_a64_emitter INTERFACE cxx_std_20)

add_executable(orbisarm-jit-probe src/arm64_jit_probe.cpp)
target_link_libraries(orbisarm-jit-probe PRIVATE orbisarm_a64_emitter)
target_compile_options(orbisarm-jit-probe PRIVATE -Wall -Wextra -Wpedantic)

add_executable(test-a64-emitter tests/test_a64_emitter.cpp)
target_link_libraries(test-a64-emitter PRIVATE orbisarm_a64_emitter)
target_compile_options(test-a64-emitter PRIVATE -Wall -Wextra -Wpedantic)

include(CTest)
if(BUILD_TESTING)
  add_test(NAME a64_emitter_encoding COMMAND test-a64-emitter)
  add_test(NAME arm64_jit_probe COMMAND orbisarm-jit-probe)
  set_tests_properties(arm64_jit_probe PROPERTIES SKIP_RETURN_CODE 77)
endif()
