enum TrafficLight {
    Red
    Yellow
    Green
}

NextLight(light: TrafficLight): TrafficLight {
    return match light {
        .Red { TrafficLight.Green }
        .Green { TrafficLight.Yellow }
        .Yellow { TrafficLight.Red }
    }
}

export Main(sys: &System): WriteError!void {
    after_red := NextLight(TrafficLight.Red) == TrafficLight.Green
    try sys.Print("{after_red}\n", (after_red))
}
