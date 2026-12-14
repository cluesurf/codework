public class Enums {
    enum TrafficLight { RED, YELLOW, GREEN }

    static TrafficLight nextLight(TrafficLight light) {
        return switch (light) {
            case RED -> TrafficLight.GREEN;
            case GREEN -> TrafficLight.YELLOW;
            case YELLOW -> TrafficLight.RED;
        };
    }

    public static void main(String[] args) {
        for (TrafficLight light : TrafficLight.values()) {
            System.out.println(light + " -> " + nextLight(light));
        }
    }
}
