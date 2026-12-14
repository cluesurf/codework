import QtQuick

QtObject {
    readonly property int base: 10

    function addBase(x: int): int {
        return x + base
    }

    function runCaller(): int {
        const base = 100
        return addBase(5)
    }

    readonly property int result: runCaller() // 15
}
