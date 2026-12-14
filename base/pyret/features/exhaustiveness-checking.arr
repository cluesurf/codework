data TrafficLight:
  | red
  | yellow
  | green
end

fun next-light(light :: TrafficLight) -> TrafficLight:
  cases (TrafficLight) light:
    | red => green
    | green => yellow
    | yellow => red
  end
where:
  next-light(red) is green
  next-light(green) is yellow
  next-light(yellow) is red
end
