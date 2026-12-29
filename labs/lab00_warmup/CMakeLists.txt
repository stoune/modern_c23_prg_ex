cmake_minimum_required(VERSION 3.25)
project(lab00_warmup LANGUAGES C)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

option(USE_SOLUTION "Build against reference solution" OFF)

if(USE_SOLUTION)
    set(LAB_CODE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/solution")
else()
    set(LAB_CODE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/src")
endif()

add_compile_options(-Wall -Wextra -Wpedantic -Werror -g)

add_library(warmup_lib STATIC "${LAB_CODE_DIR}/warmup.c")
target_include_directories(warmup_lib PUBLIC "${LAB_CODE_DIR}")

add_executable(lab00_app "${LAB_CODE_DIR}/main.c")
target_link_libraries(lab00_app PRIVATE warmup_lib)

enable_testing()

add_executable(test_lab00 tests/test_lab00.c)
target_link_libraries(test_lab00 PRIVATE warmup_lib)
target_compile_options(test_lab00 PRIVATE -UNDEBUG)

add_test(NAME Lab00UnitTest COMMAND test_lab00)
add_test(NAME Lab00CliTest
    COMMAND "${CMAKE_COMMAND}" "-DAPP=$<TARGET_FILE:lab00_app>"
        -P "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_run.cmake")

set_tests_properties(Lab00UnitTest Lab00CliTest PROPERTIES TIMEOUT 10)
