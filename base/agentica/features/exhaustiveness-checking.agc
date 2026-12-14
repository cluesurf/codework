enum TrafficLight
  Red
  Yellow
  Green
end

def next_light(light: TrafficLight) -> TrafficLight
  # Exhaustive match with no wildcard; omitting any variant fails `agentica check`.
  case light
  when TrafficLight.Red
    TrafficLight.Green
  when TrafficLight.Green
    TrafficLight.Yellow
  when TrafficLight.Yellow
    TrafficLight.Red
  end
end
