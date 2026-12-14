abbrev Point2D := Float × Float

def manhattan (point : Point2D) : Float :=
  point.1.abs + point.2.abs

def distance : Float :=
  manhattan (3.0, 4.0)
