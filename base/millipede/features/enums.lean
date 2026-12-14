inductive TrafficLight where
  | red
  | yellow
  | green
  deriving Repr

mp def nextLight (light : TrafficLight) : TrafficLight :=
  match light with
  | .red => .green
  | .green => .yellow
  | .yellow => .red

#eval nextLight .red
