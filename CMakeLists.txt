cmake_minimum_required(VERSION 3.16)

project(CYPlayer VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)

find_package(Qt6 REQUIRED COMPONENTS Quick Multimedia)

qt_standard_project_setup(REQUIRES 6.8)

set(QML_FILES
    qml/App.qml
    qml/MainWindow.qml
    qml/pages/HomePage.qml
    qml/pages/AboutPage.qml
    qml/pages/SettingsPage.qml
    qml/pages/VideoPage.qml
    qml/pages/VideoPlayerPage.qml
    qml/global/MenuItems.qml
    qml/global/AppManager.qml
    qml/components/PlayerBar.qml
    qml/components/FolderItem.qml
)

# 添加 src 子目录，获取所有源文件
add_subdirectory(src)

set(SOURCE_FILES
    src/main.cpp
    ${SRC_FILES}
)

set(RESOURCES_FILES
    qml/global/qmldir
    qml/components/qmldir
)


qt_add_executable(${PROJECT_NAME}
    ${SOURCE_FILES}
)

qt_add_qml_module(${PROJECT_NAME}
    URI CYPlayer
    VERSION 1.0
    # RESOURCE_PREFIX /qt/qml # 默认生成的qrc前缀
    RESOURCES ${RESOURCES_FILES}
    QML_FILES ${QML_FILES}
    SOURCES src/controller/videocontroller.cpp src/controller/videocontroller.h
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(${PROJECT_NAME} PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.${PROJECT_NAME}
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(${PROJECT_NAME}
    PRIVATE Qt6::Quick Qt6::Multimedia
)

target_include_directories(${PROJECT_NAME} PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/src
)

include(GNUInstallDirs)
install(TARGETS ${PROJECT_NAME}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
