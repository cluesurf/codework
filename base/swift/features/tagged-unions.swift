enum Shape {
    case circle(radius: Double)
    case rect(width: Double, height: Double)
}

func area(_ shape: Shape) -> Double {
    switch shape {
    case let .circle(radius):
        return Double.pi * radius * radius
    case let .rect(width, height):
        return width * height
    }
}

print(area(.circle(radius: 2.0)))
print(area(.rect(width: 3.0, height: 4.0)))
