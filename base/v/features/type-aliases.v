import math

type Point2D = [2]f64

fn manhattan(point Point2D) f64 {
	return math.abs(point[0]) + math.abs(point[1])
}

fn main() {
	point := Point2D([3.0, 4.0]!)
	println(manhattan(point))
}
