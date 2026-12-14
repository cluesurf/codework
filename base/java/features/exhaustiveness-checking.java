public class ExhaustivenessChecking {
    enum TrafficLight { RED, YELLOW, GREEN }

    static TrafficLight nextLight(TrafficLight light) {
        return switch (light) {
            case RED -> TrafficLight.GREEN;
            case GREEN -> TrafficLight.YELLOW;
            case YELLOW -> TrafficLight.RED;
        };
    }

    public static void main(String[] args) {
        System.out.println(nextLight(TrafficLight.RED));
        System.out.println(nextLight(TrafficLight.GREEN));
        System.out.println(nextLight(TrafficLight.YELLOW));
    }
}
