import QtQuick

QtObject {
    enum TrafficLight { Red, Yellow, Green }

    function nextLight(light: int): int {
        switch (light) {
        case TrafficLight.Red: return TrafficLight.Green
        case TrafficLight.Green: return TrafficLight.Yellow
        default: return TrafficLight.Red
        }
    }
}
