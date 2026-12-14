import QtQuick

QtObject {
    function greet(name: string, punctuation: string = "!"): string {
        return "Hello, " + name + punctuation
    }

    readonly property string standard: greet("Ada")
    readonly property string question: greet("Ada", "?")
}
