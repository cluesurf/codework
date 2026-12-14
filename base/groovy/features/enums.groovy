enum TrafficLight {
    RED, YELLOW, GREEN
}

TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLight.RED: return TrafficLight.GREEN
        case TrafficLight.GREEN: return TrafficLight.YELLOW
        case TrafficLight.YELLOW: return TrafficLight.RED
    }
}

assert nextLight(TrafficLight.RED) == TrafficLight.GREEN
assert nextLight(TrafficLight.GREEN) == TrafficLight.YELLOW
assert nextLight(TrafficLight.YELLOW) == TrafficLight.RED
println([nextLight(TrafficLight.RED), nextLight(TrafficLight.GREEN), nextLight(TrafficLight.YELLOW)])
