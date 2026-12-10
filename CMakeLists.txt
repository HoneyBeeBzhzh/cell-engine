# --- CMAKE REQUIREMENTS ---
cmake_minimum_required(VERSION 3.16)

# --- PROJECT CONFIGURATION ---
project(cell_engine LANGUAGES C)

# --- LANGUAGE CONFIGURATION ---
set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

# --- EXECUTABLE ---
add_executable(cell_engine WIN32
    main.c
)

# --- LIBRARIES ---
target_link_libraries(cell_engine PRIVATE
    user32
)

# --- COMPILER OPTIONS ---
if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(cell_engine PRIVATE
        -Wall
        -Wextra
    )
endif()