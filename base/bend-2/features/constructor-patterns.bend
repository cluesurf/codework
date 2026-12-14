type Shape:
  case Circle:
    radius: F64
  case Rect:
    width: F64
    height: F64

def area(shape: Shape) -> F64:
  match shape:
    case Circle{+radius}:
      3.141592653589793 * radius * radius
    case Rect{width, height}:
      width * height

def main() -> F64 & F64:
  (area(Rect{3.0, 4.0}), area(Circle{2.0}))
