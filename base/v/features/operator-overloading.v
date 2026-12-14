struct Vec2 {
	x f64
	y f64
}

fn (a Vec2) + (b Vec2) Vec2 {
	return Vec2{
		x: a.x + b.x
		y: a.y + b.y
	}
}

fn main() {
	sum := Vec2{ x: 1, y: 2 } + Vec2{ x: 3, y: 4 }
	println('Vec2(${sum.x}, ${sum.y})')
}
