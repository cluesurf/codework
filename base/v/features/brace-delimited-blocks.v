fn clamp(value int, low int, high int) int {
	if value < low {
		return low
	}
	if value > high {
		return high
	}
	return value
}

fn main() {
	println(clamp(15, 0, 10))
	println(clamp(-3, 0, 10))
	println(clamp(7, 0, 10))
}
