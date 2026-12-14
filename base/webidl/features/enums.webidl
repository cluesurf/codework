// String enumeration restricts values to three valid states
enum TrafficLight {
  "red",
  "yellow",
  "green"
};

[Exposed=(Window, Worker)]
interface TrafficController {
  TrafficLight nextLight(TrafficLight light);
};
