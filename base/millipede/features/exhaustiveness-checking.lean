inductive TrafficLight where
  | red
  | yellow
  | green

-- No wildcard fallback; omitting any variant fails type checking
def nextLight (light : TrafficLight) : TrafficLight :=
  match light with
  | .red => .green
  | .green => .yellow
  | .yellow => .red
