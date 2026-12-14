# cython: language_level=3

cpdef enum TrafficLight:
    RED = 0
    YELLOW = 1
    GREEN = 2


cpdef TrafficLight next_light(TrafficLight light):
    if light == TrafficLight.RED:
        return TrafficLight.GREEN
    elif light == TrafficLight.GREEN:
        return TrafficLight.YELLOW
    else:
        return TrafficLight.RED


for state in (TrafficLight.RED, TrafficLight.GREEN, TrafficLight.YELLOW):
    updated = TrafficLight(next_light(state))
    print(f"{state.name} -> {updated.name}")
