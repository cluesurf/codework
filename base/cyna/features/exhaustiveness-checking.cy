enum TrafficLight {
    Red,
    Yellow,
    Green,
}

fn next_light(light: TrafficLight): TrafficLight {
    switch light {
        case TrafficLight.Red: return TrafficLight.Green;
        case TrafficLight.Yellow: return TrafficLight.Red;
        case TrafficLight.Green: return TrafficLight.Yellow;
    }
}
