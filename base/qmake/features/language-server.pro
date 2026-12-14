# Indexed by Qt Creator QMake language services for hover and go-to-definition
TEMPLATE = app
TARGET = lsp_demo
CONFIG += c++17

defineReplace(greet) {
    name = $$1
    return("Hello, $${name}!")
}

GREETING = $$greet("Ada")
DEFINES += GREETING=\\\"$${GREETING}\\\"
SOURCES += src/main.cpp
