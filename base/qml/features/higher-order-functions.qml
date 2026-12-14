import QtQuick

QtObject {
    function applyTwice(fn, value: int): int {
        return fn(fn(value))
    }

    readonly property int result: applyTwice((x) => x + 3, 4) // 10
}
