# pragma version ^0.4.0

flag TrafficLight:
    RED
    YELLOW
    GREEN

@external
@pure
def next_light(light: TrafficLight) -> TrafficLight:
    if light == TrafficLight.RED:
        return TrafficLight.GREEN
    elif light == TrafficLight.GREEN:
        return TrafficLight.YELLOW
    return TrafficLight.RED
