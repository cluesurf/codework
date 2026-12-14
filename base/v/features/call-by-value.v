fn add_ten_locally(amount int) int {
	mut local_amount := amount
	local_amount = local_amount + 10
	return local_amount
}

fn main() {
	price := 50
	adjusted := add_ten_locally(price)
	println('returned=${adjusted} caller=${price}')
}
