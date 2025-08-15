cmake_minimum_required(VERSION 3.14)

project(data LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)


file(GLOB_RECURSE Data_src "./*.cpp" "./*.h")

add_library(${PROJECT_NAME} STATIC
  ${Data_src}
)
target_link_libraries(${PROJECT_NAME}
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Sql
    Qt${QT_VERSION_MAJOR}::Core5Compat
    Qt${QT_VERSION_MAJOR}::Mqtt
    utils
)

