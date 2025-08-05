cmake_minimum_required(VERSION 3.21)
project(CarInfotainmentSystem LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

add_subdirectory(Src)

qt_add_executable(${PROJECT_NAME}
    main.cpp
    main.qml
)

target_link_libraries(${PROJECT_NAME}
    PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
   # CarLib             # <-- From Src/CMakeLists.txt
)

qt_policy(SET QTP0001 NEW)

qt_add_qml_module(${PROJECT_NAME}
    URI Car.Infotainment
    VERSION 1.0
    QML_FILES
        main.qml
        RESOURCES resources.qrc
)
