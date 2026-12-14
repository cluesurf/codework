import QtQuick

QtObject {
    property int targetTemp: 20
    property int previousTemp: 20
    property var log: []

    onTargetTempChanged: {
        log.push(previousTemp + "->" + targetTemp)
        previousTemp = targetTemp
    }

    Component.onCompleted: {
        targetTemp = 22
        targetTemp = 19
        console.log(log.join(", ")) // 20->22, 22->19
    }
}
