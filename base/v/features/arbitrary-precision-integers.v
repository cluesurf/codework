import math.big

fn factorial(n int) big.Integer {
	mut product := big.integer_from_int(1)
	for factor in 2 .. n + 1 {
		product = product * big.integer_from_int(factor)
	}
	return product
}

fn main() {
	power := big.integer_from_int(2).pow(100)
	println(power)
	println(factorial(30))
}
