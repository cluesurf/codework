export enum TrafficLight {
  Red = 'Red',
  Yellow = 'Yellow',
  Green = 'Green',
}

function assertNever(value: never): never {
  throw new Error(`Unhandled light: ${String(value)}`)
}

export function nextLight(light: TrafficLight): TrafficLight {
  switch (light) {
    case TrafficLight.Red:
      return TrafficLight.Green
    case TrafficLight.Green:
      return TrafficLight.Yellow
    case TrafficLight.Yellow:
      return TrafficLight.Red
  }
  return assertNever(light)
}

console.log(nextLight(TrafficLight.Red))
console.log(nextLight(TrafficLight.Green))
console.log(nextLight(TrafficLight.Yellow))
