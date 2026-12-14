// Closed enum restricting TrafficLight to three named states
enum TrafficLight {
  RED = 0,
  YELLOW = 1,
  GREEN = 2,
}

service SignalService {
  TrafficLight nextLight(1: required TrafficLight light),
}
