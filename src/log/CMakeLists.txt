cmake_minimum_required(VERSION 3.14)

project(log LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

file(GLOB_RECURSE log_src "./*.cpp" "./*.h")
#aux_source_directory(. log_src)

add_library(log STATIC
  ${log_src}
)
target_link_libraries(log
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Core5Compat
)
