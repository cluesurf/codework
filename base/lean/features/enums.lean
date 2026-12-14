inductive TrafficLight where
  | red
  | yellow
  | green
  deriving BEq, Repr

def nextLight : TrafficLight → TrafficLight
  | .red => .green
  | .green => .yellow
  | .yellow => .red

def afterRed : TrafficLight := nextLight .red
def afterGreen : TrafficLight := nextLight .green
def afterYellow : TrafficLight := nextLight .yellow
