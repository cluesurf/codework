use prusti_contracts::*;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum TrafficLight {
    Red,
    Yellow,
    Green,
}

#[pure]
fn next_light(light: TrafficLight) -> TrafficLight {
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
