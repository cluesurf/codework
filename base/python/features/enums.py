from enum import Enum, auto


class TrafficLight(Enum):
    RED = auto()
    YELLOW = auto()
    GREEN = auto()


def next_light(light: TrafficLight) -> TrafficLight:
    match light:
        case TrafficLight.RED:
            return TrafficLight.GREEN
        case TrafficLight.GREEN:
            return TrafficLight.YELLOW
        case TrafficLight.YELLOW:
            return TrafficLight.RED


for state in (TrafficLight.RED, TrafficLight.GREEN, TrafficLight.YELLOW):
    print(f"{state.name} -> {next_light(state).name}")
