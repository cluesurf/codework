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
    let next = nextLight(TrafficLight.Yellow);
    print(next == TrafficLight.Red); // true
}
