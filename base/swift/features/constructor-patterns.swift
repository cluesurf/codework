enum Shape {
    case circle(Double)
    case rect(Double, Double)
}

func area(_ shape: Shape) -> Double {
    switch shape {
    case let .circle(radius):
        return Double.pi * radius * radius
    case let .rect(width, height):
        return width * height
    }
}

print(area(.rect(3, 4)))
print(area(.circle(2)))
