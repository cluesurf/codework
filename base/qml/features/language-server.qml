import QtQuick

// Analyzed by qmlls for hover types and go-to-definition
QtObject {
    function greet(name: string): string {
        return "Hello, " + name + "!"
    }

    readonly property string label: greet("Ada")
}
