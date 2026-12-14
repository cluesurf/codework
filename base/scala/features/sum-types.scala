enum Shape:
  case Circle(radius: Double)
  case Rectangle(width: Double, height: Double)

def area(shape: Shape): Double = shape match
  case Shape.Circle(radius) => math.Pi * radius * radius
  case Shape.Rectangle(width, height) => width * height

@main def run(): Unit =
  println(area(Shape.Circle(2.0)))
  println(area(Shape.Rectangle(3.0, 4.0)))
