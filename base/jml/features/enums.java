class Enums {
    enum TrafficLight { RED, YELLOW, GREEN }

    /*@ public normal_behavior
      @   requires light != null;
      @   ensures light == TrafficLight.RED ==> \result == TrafficLight.GREEN;
      @   ensures light == TrafficLight.GREEN ==> \result == TrafficLight.YELLOW;
      @   ensures light == TrafficLight.YELLOW ==> \result == TrafficLight.RED;
      @   pure
      @*/
    static TrafficLight nextLight(TrafficLight light) {
        switch (light) {
            case RED: return TrafficLight.GREEN;
            case GREEN: return TrafficLight.YELLOW;
            default: return TrafficLight.RED;
        }
    }

    public static void main(String[] args) {
        System.out.println(nextLight(TrafficLight.RED) + " " + nextLight(TrafficLight.GREEN));
    }
}
