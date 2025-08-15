cmake_minimum_required(VERSION 3.16)

project(SchemeEdit VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOMOC ON)
#开启使用qrc
set(CMAKE_AUTORCC ON)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)


#添加包管理（可以显示高亮不报错）
#list(APPEND QML_IMPORT_PATH "${CMAKE_CURRENT_SOURCE_DIR}/qml/imports")
#list(APPEND QML_IMPORT_PATH "${CMAKE_CURRENT_SOURCE_DIR}/qml/ui")

set(QML_IMPORT_PATH ${QML_IMPORT_PATH}
    CACHE STRING "Qt Creator 8.0 extra qml import paths"
    FORCE
)

#添加头文件位置
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/src)


find_package(Qt6  6.5  COMPONENTS  Core Core5Compat Gui Qml Quick Sql Widgets Mqtt REQUIRED)


#设置qml资源的qrc
set(QMLSOURCES qml/qml.qrc)
#set(SchemeEdit_src src/*)


#查找指定目录下的所有.cpp与.h文件 并存放到指定变量名SchemeEdit_src中
#file(GLOB_RECURSE QMLSOURCES "qml/*.qml" "qml/*.js" )


#添加需要构建的文件
add_executable(${PROJECT_NAME}
    ${QMLSOURCES}
    src/main.cpp
    src/app_environment.h
    项目说明.md

)

set_target_properties(${PROJECT_NAME} PROPERTIES
    MACOSX_BUNDLE_GUI_IDENTIFIER my.example.com
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

#添加所需要的QT包
target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Gui
    Qt${QT_VERSION_MAJOR}::Quick
#    Qt${QT_VERSION_MAJOR}::Qml
    Qt${QT_VERSION_MAJOR}::Core5Compat
#    Qt${QT_VERSION_MAJOR}::Widgets
#    Qt${QT_VERSION_MAJOR}::Sql
)
#添加其他的所需要的包
target_link_libraries(${PROJECT_NAME} PRIVATE logic log register utils data test model)


#添加子模块
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/data)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/logic)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/log)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/register)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/utils)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/test)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/src/model)



install(TARGETS ${PROJECT_NAME}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
