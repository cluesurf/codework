import math

struct Circle {
	radius f64
}

struct Rectangle {
	width  f64
	height f64
}

type Shape = Circle | Rectangle

fn area(shape Shape) f64 {
	return match shape {
		Circle { math.pi * shape.radius * shape.radius }
		Rectangle { shape.width * shape.height }
	}
}

fn main() {
	println('${area(Circle{ radius: 2.0 }):.5f}')
	println('${area(Rectangle{ width: 3.0, height: 4.0 }):.1f}')
}
