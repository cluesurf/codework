comptime Point2D = Tuple[Float64, Float64]


fn manhattan(point: Point2D) -> Float64:
    return abs(point[0]) + abs(point[1])


fn main():
    print(manhattan((3.0, 4.0)))
