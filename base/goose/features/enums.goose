enum TrafficLight {
    Red,
    Yellow,
    Green,
}

fn nextLight(light: TrafficLight) -> TrafficLight {
    return match light {
        TrafficLight.Red => TrafficLight.Green,
        TrafficLight.Green => TrafficLight.Yellow,
        TrafficLight.Yellow => TrafficLight.Red,
    };
}

fn main() {
    let state = nextLight(TrafficLight.Red);
    print(state == TrafficLight.Green); // true
}
