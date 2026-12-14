enum Shape {
    | Circle(Float64)
    | Rect(Float64, Float64)
}

func area(shape: Shape): Float64 {
    match (shape) {
        case Circle(r) => 3.141592653589793 * r * r
        case Rect(w, h) => w * h
    }
}

main() {
    println(area(Rect(3.0, 4.0)))
    println(area(Circle(2.0)))
}
