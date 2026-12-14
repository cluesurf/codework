enum TrafficLight {
    Red,
    Yellow,
    Green
}

function nextLight(light) {
    switch (light) {
        case TrafficLight.Red: return TrafficLight.Green;
        case TrafficLight.Green: return TrafficLight.Yellow;
        case TrafficLight.Yellow: return TrafficLight.Red;
    }
}

print(nextLight(TrafficLight.Red) + "\n");
