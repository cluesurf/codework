# Transpiles this .pro file into a native platform Makefile:
#   qmake -makefile greet.pro -o Makefile && make
TEMPLATE = app
TARGET = greet
CONFIG += console c++17
CONFIG -= app_bundle

DEFINES += GREET_NAME=\\\"Ada\\\"
SOURCES += src/greet.cpp
HEADERS += src/greet.h
