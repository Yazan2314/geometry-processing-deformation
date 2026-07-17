cmake_minimum_required(VERSION 3.16)
project(deformation)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR}/cmake)

### libIGL options: choose between header only and compiled static library
set(LIBIGL_USE_STATIC_LIBRARY OFF CACHE BOOL "Use libigl as static library" FORCE)
set(LIBIGL_GLFW   ON CACHE BOOL "Use GLFW"   FORCE)
set(LIBIGL_OPENGL ON CACHE BOOL "Use OpenGL" FORCE)

include(libigl)

# Add your project files
include_directories("include/")
if(USE_SOLUTION)
  file(GLOB SRCFILES solution/*.cpp)
else()
  file(GLOB SRCFILES source/*.cpp)
endif()

add_library(core ${SRCFILES})
target_link_libraries(core igl::core igl::glfw )

add_executable(deformation "main.cpp")
target_link_libraries(deformation core igl::core igl::opengl igl::glfw)