fn parity(n int) string {
	label := if n % 2 == 0 {
		'even'
	} else {
		'odd'
	}
	return label
}

fn main() {
	println(parity(4))
	println(parity(7))
}
