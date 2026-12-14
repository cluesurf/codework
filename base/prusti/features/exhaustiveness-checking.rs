#[derive(Debug, PartialEq, Eq)]
enum TrafficLight {
    Red,
    Yellow,
    Green,
}

fn next_light(light: TrafficLight) -> TrafficLight {
    // Omitting any variant without a fallback is rejected at compile time (E0004).
    match light {
        TrafficLight::Red => TrafficLight::Green,
        TrafficLight::Green => TrafficLight::Yellow,
        TrafficLight::Yellow => TrafficLight::Red,
    }
}

fn main() {
    assert_eq!(next_light(TrafficLight::Red), TrafficLight::Green);
    assert_eq!(next_light(TrafficLight::Green), TrafficLight::Yellow);
    assert_eq!(next_light(TrafficLight::Yellow), TrafficLight::Red);
}
