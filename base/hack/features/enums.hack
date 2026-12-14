enum TrafficLight: string {
  Red = 'red';
  Yellow = 'yellow';
  Green = 'green';
}

function nextLight(TrafficLight $light): TrafficLight {
  switch ($light) {
    case TrafficLight::Red:
      return TrafficLight::Green;
    case TrafficLight::Green:
      return TrafficLight::Yellow;
    case TrafficLight::Yellow:
      return TrafficLight::Red;
  }
}

<<__EntryPoint>>
function main(): void {
  echo nextLight(TrafficLight::Red) . "\n";
  echo nextLight(TrafficLight::Green) . "\n";
  echo nextLight(TrafficLight::Yellow) . "\n";
}
