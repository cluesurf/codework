// Closed enum type cycled exhaustively with switch
enum TrafficLight:
    Red
    Yellow
    Green

def next_light(light: TrafficLight) -> TrafficLight:
    switch light:
        case Red: return Green
        case Green: return Yellow
        case Yellow: return Red

assert next_light(Red) == Green
assert next_light(Green) == Yellow
assert next_light(Yellow) == Red
