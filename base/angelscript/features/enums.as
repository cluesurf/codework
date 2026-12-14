enum TrafficLight {
    Red,
    Yellow,
    Green
}

TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red:    return TrafficLight::Green;
        case TrafficLight::Green:  return TrafficLight::Yellow;
        case TrafficLight::Yellow: return TrafficLight::Red;
    }
    return TrafficLight::Red;
}

void main() {
    TrafficLight state = nextLight(TrafficLight::Red);
    print(int(state) + "\n");
}
