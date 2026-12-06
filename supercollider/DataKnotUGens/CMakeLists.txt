cmake_minimum_required(VERSION 3.12)
project(DataKnotUGens CXX)

# SuperCollider headers: SC_PATH = the SuperCollider source tree (git clone of supercollider), or leave it
# empty to use installed headers (e.g. the supercollider-dev package: /usr/include/SuperCollider)
set(SC_PATH "" CACHE PATH "Path to the top of the SuperCollider source tree")
set(SC_HEADER_DIRS "")
if(SC_PATH)
    if(EXISTS "${SC_PATH}/include/plugin_interface/SC_PlugIn.hpp")
        set(SC_HEADER_DIRS ${SC_PATH}/include/plugin_interface ${SC_PATH}/include/common ${SC_PATH}/common)
    elseif(EXISTS "${SC_PATH}/plugin_interface/SC_PlugIn.hpp")
        # installed headers (…/include/SuperCollider)
        set(SC_HEADER_DIRS ${SC_PATH}/plugin_interface ${SC_PATH}/common)
    endif()
else()
    foreach(dir /usr/include/SuperCollider /usr/local/include/SuperCollider /opt/homebrew/include/SuperCollider)
        if(NOT SC_HEADER_DIRS AND EXISTS "${dir}/plugin_interface/SC_PlugIn.hpp")
            set(SC_HEADER_DIRS ${dir}/plugin_interface ${dir}/common)
        endif()
    endforeach()
endif()
if(NOT SC_HEADER_DIRS)
    message(FATAL_ERROR "SuperCollider headers not found (SC_PlugIn.hpp). Get the SuperCollider source:\n"
        "  git clone --depth 1 --branch Version-3.13.0 https://github.com/supercollider/supercollider.git\n"
        "and configure with -DSC_PATH=/full/path/to/supercollider (the folder that contains include/plugin_interface),\n"
        "or install the headers (Debian/Ubuntu: sudo apt install supercollider-dev).")
endif()
message(STATUS "SuperCollider headers: ${SC_HEADER_DIRS}")

# plugin file extension: .scx on macOS/Windows; on Linux SuperCollider 3.15 uses .scx too (.so is deprecated),
# older versions only load .so. Taken from the version of the SuperCollider source in SC_PATH, or set
# -DDK_PLUGIN_SUFFIX=.scx / .so
set(DK_PLUGIN_SUFFIX "" CACHE STRING "Plugin file extension (.scx or .so), empty = automatic")
if(NOT DK_PLUGIN_SUFFIX)
    set(DK_PLUGIN_SUFFIX ".so")
    if(APPLE OR WIN32)
        set(DK_PLUGIN_SUFFIX ".scx")
    elseif(SC_PATH AND EXISTS "${SC_PATH}/SCVersion.txt")
        file(STRINGS "${SC_PATH}/SCVersion.txt" _scmajor REGEX "set\\(SC_VERSION_MAJOR")
        file(STRINGS "${SC_PATH}/SCVersion.txt" _scminor REGEX "set\\(SC_VERSION_MINOR")
        string(REGEX MATCH "[0-9]+" _scmajor "${_scmajor}")
        string(REGEX MATCH "[0-9]+" _scminor "${_scminor}")
        if(_scmajor GREATER 3 OR (_scmajor EQUAL 3 AND _scminor GREATER_EQUAL 15))
            set(DK_PLUGIN_SUFFIX ".scx")
        endif()
        message(STATUS "SuperCollider source version: ${_scmajor}.${_scminor}")
    endif()
endif()
message(STATUS "Plugin extension: ${DK_PLUGIN_SUFFIX}")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

add_library(DataKnotUGens MODULE src/DataKnotUGens.cpp)
target_include_directories(DataKnotUGens PRIVATE ${SC_HEADER_DIRS})
set_target_properties(DataKnotUGens PROPERTIES PREFIX "" SUFFIX "${DK_PLUGIN_SUFFIX}")

if(APPLE)
    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.13" CACHE STRING "")
elseif(WIN32)
    target_compile_definitions(DataKnotUGens PRIVATE NOMINMAX _USE_MATH_DEFINES)
endif()

if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
    target_compile_options(DataKnotUGens PRIVATE -O3 -ffast-math -fno-finite-math-only)
endif()

# installs straight into the quark, next to the classes
install(TARGETS DataKnotUGens LIBRARY DESTINATION ${CMAKE_CURRENT_SOURCE_DIR}/../DataKnot/Plugins)

# -----------------------------------------------------------------------------
# DataKnotAnalysis: the onset analyses computed in the audio thread (low latency).
# Built with the FluCoMa algorithms (flucoma-core). Set FLUID_PATH to a local flucoma-core checkout,
# otherwise it is downloaded.
# -----------------------------------------------------------------------------
option(DK_BUILD_ANALYSIS "Build the DataKnotAnalysis plugin (needs flucoma-core)" ON)
set(FLUID_PATH "" CACHE PATH "Optional path to a flucoma-core checkout")
set(FLUCOMA_CORE_TAG "main" CACHE STRING "flucoma-core git tag to download")

if(DK_BUILD_ANALYSIS)
    include(FetchContent)
    set(CMAKE_POSITION_INDEPENDENT_CODE ON)
    FetchContent_Declare(flucoma-core
        GIT_REPOSITORY https://github.com/flucoma/flucoma-core.git
        GIT_PROGRESS TRUE
        GIT_TAG ${FLUCOMA_CORE_TAG})
    if(FLUID_PATH)
        get_filename_component(FETCHCONTENT_SOURCE_DIR_FLUCOMA-CORE ${FLUID_PATH} ABSOLUTE)
    endif()
    FetchContent_MakeAvailable(flucoma-core)

    add_library(DataKnotAnalysis MODULE src/DataKnotAnalysis.cpp)
    target_include_directories(DataKnotAnalysis PRIVATE ${SC_HEADER_DIRS})
    target_link_libraries(DataKnotAnalysis PRIVATE FLUID_DECOMPOSITION)
    set_target_properties(DataKnotAnalysis PROPERTIES PREFIX "" SUFFIX "${DK_PLUGIN_SUFFIX}")
    if(WIN32)
        target_compile_definitions(DataKnotAnalysis PRIVATE NOMINMAX _USE_MATH_DEFINES)
    endif()
    if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
        # no -ffast-math here: the values must match the FluCoMa buffer processes exactly
        target_compile_options(DataKnotAnalysis PRIVATE -O2)
    endif()
    install(TARGETS DataKnotAnalysis LIBRARY DESTINATION ${CMAKE_CURRENT_SOURCE_DIR}/../DataKnot/Plugins)
endif()
