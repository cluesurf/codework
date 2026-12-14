type Shape:
  case Circle:
    radius: F64
  case Rectangle:
    width: F64
    height: F64

def area(shape: Shape) -> F64:
  match shape:
    case Circle{+radius}:
      3.141592653589793 * radius * radius
    case Rectangle{width, height}:
      width * height

def main() -> F64 & F64:
  (area(Circle{2.0}), area(Rectangle{3.0, 4.0}))
