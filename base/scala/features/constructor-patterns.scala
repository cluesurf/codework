enum Shape:
  case Circle(radius: Double)
  case Rect(width: Double, height: Double)

def area(shape: Shape): Double = shape match
  case Shape.Circle(r) => math.Pi * r * r
  case Shape.Rect(w, h) => w * h

@main def run(): Unit =
  println(area(Shape.Rect(3, 4)))
  println(f"${area(Shape.Circle(2))}%.3f")
