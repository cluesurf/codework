inductive Shape where
  | circle (radius : Float)
  | rectangle (width height : Float)

def area : Shape → Float
  | .circle r => 3.141592653589793 * r * r
  | .rectangle w h => w * h
