import QtQuick

QtObject {
    function sumDoubled(): int {
        const numbers = [1, 2, 3]
        let total = 0
        for (const n of numbers) {
            total += n * 2
        }
        return total
    }

    readonly property int answer: sumDoubled() // 12
}
