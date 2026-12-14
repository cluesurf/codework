inductive Shape where
  | circle (radius : Float)
  | rect (width height : Float)

def area : Shape → Float
  | .circle radius => 3.141592653589793 * radius * radius
  | .rect width height => width * height

def rectArea : Float := area (.rect 3.0 4.0)
def circleArea : Float := area (.circle 2.0)
