export enum TrafficLight {
  Red,
  Yellow,
  Green,
}

export function nextLight(light: TrafficLight): TrafficLight {
  switch (light) {
    case TrafficLight.Red:
      return TrafficLight.Green;
    case TrafficLight.Green:
      return TrafficLight.Yellow;
    default:
      return TrafficLight.Red;
  }
}

assert(nextLight(TrafficLight.Red) == TrafficLight.Green);
assert(nextLight(TrafficLight.Green) == TrafficLight.Yellow);
assert(nextLight(TrafficLight.Yellow) == TrafficLight.Red);
