export enum TrafficLight {
  Red = "Red",
  Yellow = "Yellow",
  Green = "Green",
}

export function nextLight(light: TrafficLight): TrafficLight {
  switch (light) {
    case TrafficLight.Red:
      return TrafficLight.Green;
    case TrafficLight.Green:
      return TrafficLight.Yellow;
    case TrafficLight.Yellow:
      return TrafficLight.Red;
  }
}

console.log(nextLight(TrafficLight.Red));
console.log(nextLight(TrafficLight.Green));
console.log(nextLight(TrafficLight.Yellow));
