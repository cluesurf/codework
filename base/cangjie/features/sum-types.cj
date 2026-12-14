enum Shape {
    | Circle(Float64)
    | Rectangle(Float64, Float64)
}

func area(shape: Shape): Float64 {
    match (shape) {
        case Circle(radius) => 3.141592653589793 * radius * radius
        case Rectangle(width, height) => width * height
    }
}

main() {
    println(area(Circle(2.0)))
    println(area(Rectangle(3.0, 4.0)))
}
