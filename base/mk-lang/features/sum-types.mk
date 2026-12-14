enum Shape {
    Circle(radius: f64)
    Rectangle(width: f64, height: f64)
}

Area(shape: Shape): f64 {
    return match shape {
        .Circle(radius) { 3.141592653589793 * radius * radius }
        .Rectangle(width, height) { width * height }
    }
}

export Main(sys: &System): WriteError!void {
    c := Area(Shape.Circle(radius: 2.0))
    r := Area(Shape.Rectangle(width: 3.0, height: 4.0))
    try sys.Print("{c:.5} {r:.1}\n", (c, r))
}
