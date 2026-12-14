#include <core.p4>

enum TrafficLight {
    Red,
    Yellow,
    Green
}

TrafficLight nextLight(in TrafficLight light) {
    if (light == TrafficLight.Red) {
        return TrafficLight.Green;
    } else if (light == TrafficLight.Green) {
        return TrafficLight.Yellow;
    } else {
        return TrafficLight.Red;
    }
}
