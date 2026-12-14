fn line_total(unit_price int, quantity int) int {
	return unit_price * quantity
}

fn main() {
	println(line_total(15, 3))
}
