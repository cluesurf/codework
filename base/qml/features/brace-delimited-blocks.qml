import QtQuick

QtObject {
    function clamp(value: real, low: real, high: real): real {
        if (value < low) {
            return low
        }
        if (value > high) {
            return high
        }
        return value
    }
}
