typedef enum { RED, YELLOW, GREEN } TrafficLight;
/*@ assigns \nothing;
  @ ensures light == RED    ==> \result == GREEN;
  @ ensures light == GREEN  ==> \result == YELLOW;
  @ ensures light == YELLOW ==> \result == RED;
  @*/
TrafficLight next_light(TrafficLight light) {
  switch (light) {
    case RED:    return GREEN;
    case GREEN:  return YELLOW;
    default:     return RED;
  }
}
