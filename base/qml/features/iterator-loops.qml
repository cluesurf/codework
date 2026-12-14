import QtQuick

QtObject {
    function totalWordLength(): int {
        const words = ["ant", "bear", "cat"]
        let total = 0
        for (const word of words) {
            total += word.length
        }
        return total
    }

    readonly property int result: totalWordLength() // 10
}
