enum TrafficLight
  Red
  Yellow
  Green
end

def next_light(light : TrafficLight) : TrafficLight
  case light
  in TrafficLight::Red    then TrafficLight::Green
  in TrafficLight::Green  then TrafficLight::Yellow
  in TrafficLight::Yellow then TrafficLight::Red
  end
end

puts next_light(TrafficLight::Red)
puts next_light(TrafficLight::Green)
puts next_light(TrafficLight::Yellow)
