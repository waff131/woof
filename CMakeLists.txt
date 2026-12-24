cmake_minimum_required(VERSION 3.21)
project(app VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# [self note]: ADD A SINGLETON: copy this line and change the path
# Also write "pragma Singleton" at the top of that .qml file
set_source_files_properties(app/ui/woof/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

find_package(Qt6 REQUIRED COMPONENTS Quick Widgets)

# [self note]: NEW .qml FILE in a folder listed below: do nothing, it is found automatically
# NEW FOLDER for the app: add a line like  app/ui/myfolder/*.qml
file(GLOB QML_SOURCES CONFIGURE_DEPENDS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
    app/ui/*.qml
    app/ui/layout/*.qml
)

# [self note]: PRIMITIVE VS COMPOSITE
# 
# A text input can have a box, text, placeholder and cursor inside, but it's
# still a primitive because it's generic and you build other things with it.
#
# - Primitive / base: generic, works in any app (Button, TextInput, Surface)
# - Composite: made for one specific job (WindowControls, LoginForm)

# [self note]: NEW FOLDER for woof: add it here.
file(GLOB WOOF_QML_SOURCES CONFIGURE_DEPENDS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
    app/ui/woof/*.qml
    app/ui/woof/composite/*.qml
    app/ui/woof/primitive/*.qml
)

# [self note]: NEW FONT: drop the .ttf in this folder, it is found automatically
# Path in QML: "qrc:/qt/qml/ui/app/ui/assets/fonts/NAME.ttf"
file(GLOB_RECURSE FONT_SOURCES CONFIGURE_DEPENDS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} app/ui/assets/fonts/*.ttf)

set(QT_QML_GENERATE_QMLLS_INI ON)

qt_standard_project_setup(REQUIRES 6.5)
qt_add_executable(app main.cpp)
qt_policy(SET QTP0004 NEW)

qt_add_qml_module(woof
    STATIC
    URI woof
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/woof
    QML_FILES
      ${WOOF_QML_SOURCES}
)

# [self note]: NEW MODULE (new "import name"): copy this, remove the #, change name and NAME
# file(GLOB NAME_QML_SOURCES CONFIGURE_DEPENDS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
#     app/ui/name/*.qml
# )
# qt_add_qml_module(name
#     STATIC
#     URI name
#     VERSION 1.0
#     OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/name
#     QML_FILES
#       ${NAME_QML_SOURCES}
# )
# Then add  name nameplugin  to target_link_libraries at the bottom

qt_add_qml_module(app
    URI ui
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/ui
    QML_FILES
      ${QML_SOURCES}
    RESOURCES
      ${FONT_SOURCES}
    # [self note]: ADD C++ BACKEND: remove the # and list each file
    # SOURCES
    #   app/backend/myclass.h
    #   app/backend/myclass.cpp
)

target_include_directories(app PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/app/backend)

# [self note]: NEW MODULE: add  name nameplugin  here
target_link_libraries(app PRIVATE Qt6::Quick Qt6::Widgets woof woofplugin)