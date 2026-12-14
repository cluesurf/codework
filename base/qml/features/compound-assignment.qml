import QtQuick

QtObject {
    property int callCounter: 0

    function bumpSlot(counts, getIndex): void {
        counts[getIndex()] += 5
    }

    Component.onCompleted: {
        const counts = [1, 2, 3]
        bumpSlot(counts, () => { callCounter += 1; return 1 })
        console.log(counts[1], callCounter) // 7, 1
    }
}
