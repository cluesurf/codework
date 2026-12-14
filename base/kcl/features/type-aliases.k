type Point2D = [float]

manhattan = lambda point: Point2D -> float {
    abs(point[0]) + abs(point[1])
}

coordinates: [float] = [3.0, 4.0]
assert manhattan(coordinates) == 7.0
