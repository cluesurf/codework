enum TrafficLight { Red, Yellow, Green }

proc nextLight(light: TrafficLight): TrafficLight {
  select light {
    when TrafficLight.Red do return TrafficLight.Green;
    when TrafficLight.Green do return TrafficLight.Yellow;
    when TrafficLight.Yellow do return TrafficLight.Red;
    otherwise do halt("unreachable TrafficLight state");
  }
}

assert(nextLight(TrafficLight.Red) == TrafficLight.Green);
assert(nextLight(TrafficLight.Green) == TrafficLight.Yellow);
assert(nextLight(TrafficLight.Yellow) == TrafficLight.Red);
writeln(nextLight(TrafficLight.Red));
