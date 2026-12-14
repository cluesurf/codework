import QtQuick

QtObject {
    function halvings(n: int): int {
        let count = 0
        while (n > 1) {
            n = Math.floor(n / 2)
            count += 1
        }
        return count
    }

    readonly property int zeroIterations: halvings(1) // 0
}
