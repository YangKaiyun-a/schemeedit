cmake_minimum_required(VERSION 3.14)

project(utils LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

file(GLOB_RECURSE Utils_src "./*.cpp" "./*.h")

add_library(${PROJECT_NAME} STATIC
  ${Utils_src}
)
target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Core5Compat
)

