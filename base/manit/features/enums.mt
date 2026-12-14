enum TrafficLight {
    Red,
    Yellow,
    Green,
}

fn next_light(light: TrafficLight) -> TrafficLight {
    match light {
        TrafficLight::Red => { return TrafficLight::Green; }
        TrafficLight::Green => { return TrafficLight::Yellow; }
        TrafficLight::Yellow => { return TrafficLight::Red; }
    }
}
