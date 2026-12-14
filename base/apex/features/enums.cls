public class TrafficController {
    public enum TrafficLight { RED, YELLOW, GREEN }

    public static TrafficLight nextLight(TrafficLight light) {
        switch on light {
            when RED    { return TrafficLight.GREEN; }
            when GREEN  { return TrafficLight.YELLOW; }
            when YELLOW { return TrafficLight.RED; }
        }
        return TrafficLight.RED;
    }
}
