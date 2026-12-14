let TrafficLight = type Enum ["Red", "Yellow", "Green"]

let nextLight = fun(light: TrafficLight) -> TrafficLight do
  if light == "Red" then
    return("Green")
  elif light == "Green" then
    return("Yellow")
  else
    return("Red")
  end
end

print([nextLight("Red"), nextLight("Green"), nextLight("Yellow")])
