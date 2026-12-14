import QtQuick

QtObject {
    function sumPositives(): int {
        const items = [3, -1, 4, -2, 5]
        let total = 0
        for (const item of items) {
            if (item < 0) {
                continue
            }
            total += item
        }
        return total
    }

    readonly property int result: sumPositives() // 12
}
