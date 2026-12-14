inductive Shape where
  | circle (radius : Float)
  | rectangle (width : Float) (height : Float)

def area (shape : Shape) : Float :=
  match shape with
  | Shape.circle radius => 3.14159265 * radius * radius
  | Shape.rectangle width height => width * height

#eval area (Shape.circle 2.0)
#eval area (Shape.rectangle 3.0 4.0)
