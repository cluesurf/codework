enum TrafficLight
  Red
  Yellow
  Green
end

def next_light(light: TrafficLight) -> TrafficLight
  case light
  when TrafficLight.Red
    TrafficLight.Green
  when TrafficLight.Green
    TrafficLight.Yellow
  when TrafficLight.Yellow
    TrafficLight.Red
  end
end
