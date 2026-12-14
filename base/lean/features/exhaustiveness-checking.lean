inductive TrafficLight where
  | red
  | yellow
  | green

def nextLight : TrafficLight → TrafficLight
  | .red => .green
  | .green => .yellow
  | .yellow => .red

-- Omitting any constructor above causes Lean's exhaustiveness checker to fail compilation.
def afterRed : TrafficLight := nextLight .red
def afterGreen : TrafficLight := nextLight .green
def afterYellow : TrafficLight := nextLight .yellow
