import QtQuick

// Canonical layout produced deterministically by qmlformat
QtObject {
    function greet(name: string): string {
        return "Hello, " + name + "!"
    }

    readonly property string label: greet("Ada")
}
