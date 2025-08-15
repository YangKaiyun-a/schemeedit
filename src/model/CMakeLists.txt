cmake_minimum_required(VERSION 3.14)

project(model LANGUAGES CXX)



file(GLOB_RECURSE model_src "./*.cpp" "./*.h")

add_library(${PROJECT_NAME} STATIC

  ${model_src}
)
target_link_libraries(${PROJECT_NAME}
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Core5Compat
    utils
    data
)

