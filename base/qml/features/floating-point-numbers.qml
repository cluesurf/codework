import QtQuick

QtObject {
    function circleArea(radius: real): real {
        return 3.141592653589793 * radius * radius
    }

    readonly property real area: circleArea(2.5)
    readonly property real posInf: 1.0 / 0.0
    readonly property real notANumber: 0.0 / 0.0
    readonly property bool nanDiffers: notANumber !== notANumber
}
