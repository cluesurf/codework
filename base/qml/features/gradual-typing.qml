import QtQuick

QtObject {
    function loadRaw(flag: bool): var {
        return flag ? 21 : "bad"
    }

    function doubleCount(n: int): int {
        return n * 2
    }

    Component.onCompleted: {
        console.log(doubleCount(loadRaw(true))) // 42
    }
}
