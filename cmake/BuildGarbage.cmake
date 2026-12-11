# --- NORMALIZE PATHS ---
get_filename_component(
    SOURCE_FILE "${SOURCE_FILE}" ABSOLUTE
)

get_filename_component(
    SOURCE_DIR "${SOURCE_DIR}" ABSOLUTE
)

get_filename_component(
    OUTPUT_DIR "${OUTPUT_DIR}" ABSOLUTE
)

# --- VALIDATE SOURCE FILE ---
if(NOT EXISTS "${SOURCE_FILE}")
    message(FATAL_ERROR "Source file does not exist")
endif()

# --- VALIDATE SOURCE LOCATION ---
get_filename_component(
    GARBAGE_DIR "${SOURCE_DIR}/garbage" REALPATH
)

get_filename_component(
    SOURCE_REAL_PATH "${SOURCE_FILE}" REALPATH
)

file(RELATIVE_PATH
    SOURCE_RELATIVE_PATH
    "${GARBAGE_DIR}"
    "${SOURCE_REAL_PATH}"
)

if(IS_ABSOLUTE "${SOURCE_RELATIVE_PATH}"
   OR SOURCE_RELATIVE_PATH MATCHES "^\\.\\.(/|$)")

    message(FATAL_ERROR
        "Source file must be located inside garbage/"
    )
endif()

get_filename_component(
    SOURCE_EXTENSION "${SOURCE_FILE}" EXT
)

if(NOT SOURCE_EXTENSION STREQUAL ".c")
    message(FATAL_ERROR "Expected a C source file")
endif()

# --- EXTRACT SOURCE NAME ---
get_filename_component(
    SOURCE_NAME "${SOURCE_FILE}" NAME_WE
)

# --- GIT BUILD IDENTIFICATION ---
execute_process(
    COMMAND git describe --tags --always --abbrev=7 --match "v[0-9]*"
    WORKING_DIRECTORY "${SOURCE_DIR}"
    OUTPUT_VARIABLE BUILD_ID
    OUTPUT_STRIP_TRAILING_WHITESPACE
    RESULT_VARIABLE GIT_RESULT
)

if(NOT GIT_RESULT STREQUAL "0")
    set(BUILD_ID "unknown")
endif()

# --- OUTPUT DIRECTORY ---
file(MAKE_DIRECTORY "${OUTPUT_DIR}")

# --- OUTPUT FILES ---
set(ARTIFACT_NAME
    "${SOURCE_NAME}-${BUILD_ID}-garbage"
)

set(OUTPUT_FILE
    "${OUTPUT_DIR}/${ARTIFACT_NAME}.exe"
)

set(SNAPSHOT_FILE
    "${OUTPUT_DIR}/${ARTIFACT_NAME}.c"
)

set(TEMP_FILE
    "${OUTPUT_DIR}/${SOURCE_NAME}-temporary.exe"
)

# --- COMPILATION ---
execute_process(
    COMMAND gcc
        "${SOURCE_FILE}"
        -std=c17
        -Wall
        -Wextra
        -g
        -mwindows
        -luser32
        -o "${TEMP_FILE}"
    RESULT_VARIABLE BUILD_RESULT
)

# --- HANDLE COMPILATION FAILURE ---
if(NOT BUILD_RESULT STREQUAL "0")
    file(REMOVE "${TEMP_FILE}")
    message(FATAL_ERROR "Garbage compilation failed")
endif()

# --- SAVE EXECUTABLE ---
file(RENAME
    "${TEMP_FILE}"
    "${OUTPUT_FILE}"
)

# --- SAVE SOURCE SNAPSHOT ---
configure_file(
    "${SOURCE_FILE}"
    "${SNAPSHOT_FILE}"
    COPYONLY
)

# --- REMOVE OUTDATED ARTIFACTS ---
file(GLOB OLD_BUILDS
    "${OUTPUT_DIR}/${SOURCE_NAME}-*-garbage.exe"
    "${OUTPUT_DIR}/${SOURCE_NAME}-*-garbage.c"
)

foreach(BUILD_FILE IN LISTS OLD_BUILDS)
    if(NOT BUILD_FILE STREQUAL OUTPUT_FILE
       AND NOT BUILD_FILE STREQUAL SNAPSHOT_FILE)

        file(REMOVE "${BUILD_FILE}")
    endif()
endforeach()

# --- BUILD INFORMATION ---
message(STATUS "Build ID: ${BUILD_ID}-garbage")
message(STATUS "Executable: ${OUTPUT_FILE}")
message(STATUS "Source snapshot: ${SNAPSHOT_FILE}")