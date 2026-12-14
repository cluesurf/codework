enum Shape {
    case Circle(Float64)
    case Rectangle(Float64, Float64)
}

def area(shape: Shape): Float64 =
    match shape {
        case Shape.Circle(radius)          => 3.141592653589793 * radius * radius
        case Shape.Rectangle(width, height) => width * height
    }

def main(): Unit \ IO =
    println(area(Shape.Circle(2.0)));
    println(area(Shape.Rectangle(3.0, 4.0)))
