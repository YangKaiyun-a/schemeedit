cmake_minimum_required(VERSION 3.14)

project(register LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

file(GLOB_RECURSE Register_src "./*.cpp" "./*.h")

add_library(${PROJECT_NAME} STATIC
  ${Register_src}
)
target_link_libraries(${PROJECT_NAME}
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Core5Compat
    Qt${QT_VERSION_MAJOR}::Qml
    logic
)



