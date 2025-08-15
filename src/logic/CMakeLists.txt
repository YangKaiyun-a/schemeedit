cmake_minimum_required(VERSION 3.14)

project(logic LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)


file(GLOB_RECURSE logic_src "./*.cpp" "./*.h")

add_library(${PROJECT_NAME} STATIC
  ${logic_src}
)
target_link_libraries(${PROJECT_NAME}
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Core5Compat
    utils
    data
)

