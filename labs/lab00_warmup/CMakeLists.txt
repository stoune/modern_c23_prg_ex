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

add_executable(lab00_app "${LAB_CODE_DIR}/main.c")

enable_testing()

add_test(NAME Lab00CliTest
    COMMAND "${CMAKE_COMMAND}" "-DAPP=$<TARGET_FILE:lab00_app>"
        -P "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_run.cmake")

set_tests_properties(Lab00CliTest PROPERTIES TIMEOUT 10)
