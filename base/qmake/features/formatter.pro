# Formatted in canonical QMake style (4-space blocks, aligned assignments)
TEMPLATE = app
TARGET = formatter_demo

defineReplace(greet) {
    name = $$1
    return("Hello, $${name}!")
}

unix {
    message($$greet("Ada"))
}
