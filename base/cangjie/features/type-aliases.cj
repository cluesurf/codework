import std.math.abs

type Point2D = (Float64, Float64)

func manhattan(p: Point2D): Float64 {
    return abs(p[0]) + abs(p[1])
}

main() {
    let plain: (Float64, Float64) = (3.0, 4.0)
    println(manhattan(plain))
}
