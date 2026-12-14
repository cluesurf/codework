[indent=4]

enum TrafficLight
    RED
    YELLOW
    GREEN

def next_light (light : TrafficLight) : TrafficLight
    case light
        when TrafficLight.RED
            return TrafficLight.GREEN
        when TrafficLight.GREEN
            return TrafficLight.YELLOW
        default
            return TrafficLight.RED

init
    print ("%d", (int) next_light (TrafficLight.RED))
