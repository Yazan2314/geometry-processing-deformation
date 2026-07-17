if(TARGET igl::core)
    return()
endif()

include(FetchContent)

# libigl normally fetches Eigen from gitlab.com, which is blocked on some
# networks. Fetch it from the official GitHub mirror instead; libigl's own
# eigen.cmake will see the target already exists and skip its own fetch.
if(NOT TARGET Eigen3::Eigen)
    message(STATUS "Finding/Downloading Eigen (via GitHub mirror)...")
    FetchContent_Declare(
        eigen
        GIT_REPOSITORY https://github.com/eigen-mirror/eigen.git
        GIT_TAG 3.4.0
        GIT_SHALLOW TRUE
    )
    FetchContent_GetProperties(eigen)
    if(NOT eigen_POPULATED)
        if(POLICY CMP0169)
            cmake_policy(SET CMP0169 OLD)
        endif()
        FetchContent_Populate(eigen)
    endif()
    add_library(Eigen3_Eigen INTERFACE)
    add_library(Eigen3::Eigen ALIAS Eigen3_Eigen)
    target_include_directories(Eigen3_Eigen SYSTEM INTERFACE
        $<BUILD_INTERFACE:${eigen_SOURCE_DIR}>)
endif()

message(STATUS "Finding/Downloading libigl...")
FetchContent_Declare(
    libigl
    GIT_REPOSITORY https://github.com/libigl/libigl.git
    GIT_TAG v2.6.0
)
FetchContent_MakeAvailable(libigl)