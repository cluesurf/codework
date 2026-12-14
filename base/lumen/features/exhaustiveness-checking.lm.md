enum TrafficLight
  Red
  Yellow
  Green
end

cell nextLight(light: TrafficLight) -> TrafficLight
  match light
    Red -> return Green
    Green -> return Yellow
    Yellow -> return Red
  end
end
