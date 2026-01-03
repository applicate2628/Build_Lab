cmake_minimum_required(VERSION 3.15)
project(hello_lib LANGUAGES CXX)

# ------------------ C++ flags ------------------
if(CMAKE_CXX_COMPILER_ID MATCHES "MSVC|GNU|Clang")
    message(STATUS "C++ Compiler detected, using /std:c++latest or equivalent")
    add_compile_options($<$<COMPILE_LANGUAGE:CXX>:/std:c++latest>)
endif()

# ------------------ Choosing Static or DLL Library ------------------
option(BUILD_SHARED "Build DLL instead of static lib" OFF)

if(BUILD_SHARED)
    # ===== SHARED (dynamic) library =====
    # Important: must be set before add_library
    set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS ON)

    add_library(hello_lib SHARED
        src/hello.cpp
    )

    target_include_directories(hello_lib PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}
    )
else()
    # ===== STATIC library =====
    add_library(hello_lib STATIC
        src/hello.cpp
    )

    target_include_directories(hello_lib PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}
    )
endif()

# ===== App =====
add_executable(app src/main.cpp)

target_link_libraries(app PRIVATE hello_lib)
