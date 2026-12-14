import QtQuick

QtObject {
    // Hot loop compiled to native machine code by Qt's QV4 JIT
    function sumStep(n: int): real {
        let total = 0
        for (let i = 1; i <= n; i += 1) {
            total += i
        }
        return total
    }

    readonly property real result: sumStep(100000)
}
