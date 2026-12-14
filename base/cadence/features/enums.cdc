access(all) enum TrafficLight: UInt8 {
    access(all) case red
    access(all) case yellow
    access(all) case green
}

access(all) fun nextLight(_ light: TrafficLight): TrafficLight {
    switch light {
    case TrafficLight.red:
        return TrafficLight.green
    case TrafficLight.green:
        return TrafficLight.yellow
    case TrafficLight.yellow:
        return TrafficLight.red
    default:
        panic("invalid traffic light")
    }
}

access(all) fun main(): [UInt8] {
    return [
        nextLight(TrafficLight.red).rawValue,
        nextLight(TrafficLight.green).rawValue,
        nextLight(TrafficLight.yellow).rawValue
    ]
}
