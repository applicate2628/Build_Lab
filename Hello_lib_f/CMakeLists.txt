cmake_minimum_required(VERSION 3.15)
project(hello_lib LANGUAGES CXX Fortran)

# ------------------ C++ flas ------------------
if(NOT CMAKE_Fortran_COMPILER_ID STREQUAL "IntelLLVM")
    message(STATUS "C++ Compiler detected, using /std:c++latest")
    add_compile_options($<$<COMPILE_LANGUAGE:CXX>:/std:c++latest>)
endif()

# ------------------ Choosing of static or shared lib ------------------
option(BUILD_SHARED "Build DLL instead of static lib" OFF)

# ------------------ Fortran library ------------------
if(BUILD_SHARED)
    set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS ON)
	
    add_library(fortran_lib SHARED src/hello_c.f90)
   # set_target_properties(fortran_lib PROPERTIES
   #     WINDOWS_EXPORT_ALL_SYMBOLS ON
   # )
else()
    add_library(fortran_lib STATIC src/hello_c.f90)
endif()

# ------------------ C++ executable ------------------
add_executable(app src/main.cpp)

# ------------------ Link Fortran library ------------------
# CMake substitutes .lib (static or import library)
target_link_libraries(app PRIVATE fortran_lib)

# ------------------ DLL Copy (if shared) ------------------
if(BUILD_SHARED)
    add_custom_command(TARGET app POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_FILE:fortran_lib>          # DLL
            $<TARGET_FILE_DIR:app>)             # exe Folder
endif()
