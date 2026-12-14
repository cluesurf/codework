enum TrafficLight {
    RED,
    YELLOW,
    GREEN
}

TrafficLight next_light (TrafficLight light) {
    switch (light) {
        case TrafficLight.RED:
            return TrafficLight.GREEN;
        case TrafficLight.GREEN:
            return TrafficLight.YELLOW;
        case TrafficLight.YELLOW:
            return TrafficLight.RED;
        default:
            assert_not_reached ();
    }
}

void main () {
    print ("%s\n", next_light (TrafficLight.RED).to_string ());
    print ("%s\n", next_light (TrafficLight.GREEN).to_string ());
    print ("%s\n", next_light (TrafficLight.YELLOW).to_string ());
}
