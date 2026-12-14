import QtQuick

QtObject {
    // QML embeds imperative JavaScript blocks directly inside declarative objects
    function addFast(a: int, b: int): int {
        const sum = a + b
        return sum
    }

    readonly property int result: addFast(19, 23)
}
