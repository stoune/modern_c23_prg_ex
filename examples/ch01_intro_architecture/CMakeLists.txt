cmake_minimum_required(VERSION 3.25)
project(ch01_intro_architecture LANGUAGES C)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

add_executable(audit_env main.c)
target_compile_options(audit_env PRIVATE -Wall -Wextra -Wpedantic -Werror)
