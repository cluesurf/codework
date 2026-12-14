use fmt;

export fn add_ten_locally(amount: int) int = {
	amount = amount + 10;
	return amount;
};

export fn main() void = {
	let price = 50;
	const updated = add_ten_locally(price);
	assert(updated == 60 && price == 50);
	fmt::printfln("returned={} price={}", updated, price)!;
};
