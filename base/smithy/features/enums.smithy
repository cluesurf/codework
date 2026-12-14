$version: "2.0"

namespace example.traffic

enum TrafficLight {
    RED = "Red"
    YELLOW = "Yellow"
    GREEN = "Green"
}

operation NextLight {
    input := { @required light: TrafficLight }
    output := { @required next: TrafficLight }
}
