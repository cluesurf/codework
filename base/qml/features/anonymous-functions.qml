import QtQuick

QtObject {
    function makeAdder(step: int) {
        return (value) => value + step
    }

    Component.onCompleted: {
        const addFive = makeAdder(5)
        console.log(addFive(7)) // 12
    }
}
