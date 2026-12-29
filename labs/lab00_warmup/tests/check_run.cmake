cmake_minimum_required(VERSION 3.25)

set(expected "perimeter = 22")

execute_process(
    COMMAND "${APP}"
    RESULT_VARIABLE status
    OUTPUT_VARIABLE output
    OUTPUT_STRIP_TRAILING_WHITESPACE)

if(NOT "${status}" STREQUAL "0")
    message(FATAL_ERROR "Програма завершилася з кодом ${status}, а має бути 0.")
endif()

if(NOT "${output}" STREQUAL "${expected}")
    string(REPLACE "\n" "\n    " expected "${expected}")
    string(REPLACE "\n" "\n    " output "${output}")
    message(FATAL_ERROR
        "  Очікували:\n    ${expected}\n"
        "  Надруковано:\n    ${output}")
endif()

message(STATUS "${output}")
