typealias Point2D = (Double, Double)

func manhattan(_ point: Point2D) -> Double {
    abs(point.0) + abs(point.1)
}

let coords: (Double, Double) = (3.0, 4.0)
print(manhattan(coords))
