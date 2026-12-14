public class Enums {
    enum TrafficLight { RED, YELLOW, GREEN }

    public static TrafficLight nextLight(TrafficLight light) {
        switch (light) {
            case RED: return TrafficLight.GREEN;
            case GREEN: return TrafficLight.YELLOW;
            case YELLOW: return TrafficLight.RED;
        }
        throw new IllegalStateException("Unknown light: " + light);
    }
}
