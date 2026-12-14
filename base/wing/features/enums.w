enum TrafficLight {
  Red,
  Yellow,
  Green,
}

let nextLight = (light: TrafficLight): TrafficLight => {
  if light == TrafficLight.Red {
    return TrafficLight.Green;
  } elif light == TrafficLight.Green {
    return TrafficLight.Yellow;
  } else {
    return TrafficLight.Red;
  }
};

assert(nextLight(TrafficLight.Red) == TrafficLight.Green);
assert(nextLight(TrafficLight.Yellow) == TrafficLight.Red);
