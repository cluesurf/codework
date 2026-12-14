import QtQuick

QtObject {
    property int probeCount: 0

    function safeDivides(divisor: int, dividend: int): bool {
        return divisor !== 0 && (dividend % divisor === 0)
    }

    function probeSideEffect(): bool {
        probeCount += 1
        return true
    }

    Component.onCompleted: {
        const divZeroSafe = safeDivides(0, 10)
        const skipped = true || probeSideEffect()
        console.log(divZeroSafe, skipped, probeCount) // false true 0
    }
}
