# Cross-compile using built-in mkspecs:
#   qmake -spec linux-g++ hello.pro
#   qmake -spec macx-clang QMAKE_APPLE_DEVICE_ARCHS=arm64 hello.pro
TEMPLATE = app
TARGET = hello
CONFIG += console c++17

linux-g++ {
    QMAKE_CXXFLAGS += -march=x86-64
}
macx-clang {
    QMAKE_APPLE_DEVICE_ARCHS = arm64
}

SOURCES += src/hello.cpp
