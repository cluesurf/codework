enum TrafficLight {
    case red
    case yellow
    case green
}

func nextLight(_ light: TrafficLight) -> TrafficLight {
    switch light {
    case .red: .green
    case .green: .yellow
    case .yellow: .red
    }
}

print(nextLight(.red), nextLight(.green), nextLight(.yellow))
