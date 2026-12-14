enum TrafficLight {
  RED, YELLOW, GREEN
}

TrafficLight nextLight(TrafficLight light) {
  switch (light) {
    case RED: return TrafficLight.GREEN;
    case GREEN: return TrafficLight.YELLOW;
    default: return TrafficLight.RED;
  }
}
