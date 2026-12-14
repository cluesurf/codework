import QtQuick

// Compiled to C++ by Qt's QML Type Compiler (qmltc)
QtObject {
    function greet(name: string): string {
        return "Hello, " + name + "!"
    }

    readonly property string greeting: greet("Ada")
}
