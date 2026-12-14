import QtQuick

Item {
    property var observed: []

    QtObject {
        id: player
        signal healthChanged(int newHealth)
        onHealthChanged: (h) => observed.push(h)
    }

    Component.onCompleted: {
        player.healthChanged(80)
        console.log(observed[0]) // 80
    }
}
