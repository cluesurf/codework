import QtQuick

QtObject {
    function applyPipeline(startValue: int): int {
        const addOne = (x) => x + 1
        const square = (x) => x * x
        const ops = [addOne, square]
        let value = startValue
        for (const fn of ops) {
            value = fn(value)
        }
        return value
    }

    readonly property int result: applyPipeline(3) // 16
}
