enum Shape {
    case Circle(Float64)
    case Rect(Float64, Float64)
}

def area(shape: Shape): Float64 =
    match shape {
        case Shape.Circle(r)  => 3.141592653589793 * r * r
        case Shape.Rect(w, h) => w * h
    }

def main(): Unit \ IO =
    println(area(Shape.Rect(3.0, 4.0)));
    println(area(Shape.Circle(2.0)))
