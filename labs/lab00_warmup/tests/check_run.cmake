execute_process(
    COMMAND "${APP}"
    RESULT_VARIABLE status
    OUTPUT_VARIABLE output
    OUTPUT_STRIP_TRAILING_WHITESPACE)

if(NOT status STREQUAL "0")
    message(FATAL_ERROR "lab00_app did not succeed: ${status}")
endif()

if(NOT output MATCHES "^C23 environment ready \\(__STDC_VERSION__ = [0-9]+L, min = 202311L\\)")
    message(FATAL_ERROR "Unexpected lab00_app output: ${output}")
endif()

message(STATUS "${output}")
