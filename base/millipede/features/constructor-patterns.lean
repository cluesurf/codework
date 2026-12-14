inductive Shape where
  | circle (r : Float)
  | rect (w : Float) (h : Float)

def area (shape : Shape) : Float :=
  match shape with
  | .circle r => 3.14159265 * r * r
  | .rect w h => w * h

#eval (area (.circle 2.0), area (.rect 3.0 4.0))
