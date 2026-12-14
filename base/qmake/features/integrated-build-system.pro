# Build with: qmake greet-cli.pro && make
TEMPLATE = app
TARGET = greet-cli
CONFIG += console c++17
CONFIG -= app_bundle
QT -= gui

SOURCES += src/main.cpp src/greeter.cpp
HEADERS += src/greeter.h
DESTDIR = $$OUT_PWD/bin
