#[derive(Debug)]
enum TrafficLight {
    Red,
    Yellow,
    Green,
}

fn next_light(light: TrafficLight) -> TrafficLight {
    match light {
        TrafficLight::Red => TrafficLight::Green,
        TrafficLight::Green => TrafficLight::Yellow,
        TrafficLight::Yellow => TrafficLight::Red,
    }
}

fn main() {
    println!("{:?} {:?} {:?}", next_light(TrafficLight::Red), next_light(TrafficLight::Green), next_light(TrafficLight::Yellow));
}
