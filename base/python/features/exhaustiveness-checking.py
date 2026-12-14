# Verified statically with mypy or pyright via typing.assert_never
from enum import Enum, auto
from typing import assert_never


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
    assert_never(light)


for state in (TrafficLight.RED, TrafficLight.GREEN, TrafficLight.YELLOW):
    print(f"{state.name} -> {next_light(state).name}")
