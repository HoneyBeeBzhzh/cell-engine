# --- GIT BUILD IDENTIFICATION ---
execute_process(
    COMMAND git describe --tags --always --abbrev=7 --match "v[0-9]*"
    WORKING_DIRECTORY "${SOURCE_DIR}"
    OUTPUT_VARIABLE BUILD_ID
    OUTPUT_STRIP_TRAILING_WHITESPACE
    RESULT_VARIABLE GIT_RESULT
)

# --- WORKING TREE STATUS ---
execute_process(
    COMMAND git status --porcelain
    WORKING_DIRECTORY "${SOURCE_DIR}"
    OUTPUT_VARIABLE GIT_STATUS
    OUTPUT_STRIP_TRAILING_WHITESPACE
    RESULT_VARIABLE STATUS_RESULT
)

# --- DIRTY BUILD DETECTION ---
if(NOT GIT_RESULT STREQUAL "0"
   OR NOT STATUS_RESULT STREQUAL "0")

    set(BUILD_ID "unknown-dirty")

elseif(NOT GIT_STATUS STREQUAL "")
    string(APPEND BUILD_ID "-dirty")
endif()

# --- OUTPUT FILE ---
file(MAKE_DIRECTORY "${OUTPUT_DIR}")

set(OUTPUT_FILE
    "${OUTPUT_DIR}/cell_engine-${BUILD_ID}.exe"
)

# --- COPY EXECUTABLE ---
execute_process(
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
        "${EXECUTABLE}"
        "${OUTPUT_FILE}"
    RESULT_VARIABLE COPY_RESULT
)

if(NOT COPY_RESULT STREQUAL "0")
    message(FATAL_ERROR "Failed to save build artifact")
endif()

# --- REMOVE OUTDATED DIRTY BUILDS ---
file(GLOB DIRTY_BUILDS
    "${OUTPUT_DIR}/cell_engine-*-dirty.exe"
)

foreach(BUILD_FILE IN LISTS DIRTY_BUILDS)
    if(NOT BUILD_FILE STREQUAL OUTPUT_FILE)
        file(REMOVE "${BUILD_FILE}")
    endif()
endforeach()

# --- BUILD INFORMATION ---
message(STATUS "Build ID: ${BUILD_ID}")
message(STATUS "Artifact: ${OUTPUT_FILE}")