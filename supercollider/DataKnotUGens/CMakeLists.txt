cmake_minimum_required(VERSION 3.12)
project(DataKnotUGens CXX)

# Path to the SuperCollider source tree (only the headers are needed)
set(SC_PATH "" CACHE PATH "Path to the top of the SuperCollider source tree")
if(NOT SC_PATH)
    message(FATAL_ERROR "Set SC_PATH to the SuperCollider source folder: cmake -DSC_PATH=/path/to/supercollider ..")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

add_library(DataKnotUGens MODULE src/DataKnotUGens.cpp)
target_include_directories(DataKnotUGens PRIVATE
    ${SC_PATH}/include/plugin_interface
    ${SC_PATH}/include/common
    ${SC_PATH}/common
)
set_target_properties(DataKnotUGens PROPERTIES PREFIX "")

if(APPLE)
    set_target_properties(DataKnotUGens PROPERTIES SUFFIX ".scx")
    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.13" CACHE STRING "")
elseif(WIN32)
    set_target_properties(DataKnotUGens PROPERTIES SUFFIX ".scx")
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
    target_include_directories(DataKnotAnalysis PRIVATE
        ${SC_PATH}/include/plugin_interface
        ${SC_PATH}/include/common
        ${SC_PATH}/common
    )
    target_link_libraries(DataKnotAnalysis PRIVATE FLUID_DECOMPOSITION)
    set_target_properties(DataKnotAnalysis PROPERTIES PREFIX "")
    if(APPLE)
        set_target_properties(DataKnotAnalysis PROPERTIES SUFFIX ".scx")
    elseif(WIN32)
        set_target_properties(DataKnotAnalysis PROPERTIES SUFFIX ".scx")
        target_compile_definitions(DataKnotAnalysis PRIVATE NOMINMAX _USE_MATH_DEFINES)
    endif()
    if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
        # no -ffast-math here: the values must match the FluCoMa buffer processes exactly
        target_compile_options(DataKnotAnalysis PRIVATE -O2)
    endif()
    install(TARGETS DataKnotAnalysis LIBRARY DESTINATION ${CMAKE_CURRENT_SOURCE_DIR}/../DataKnot/Plugins)
endif()
