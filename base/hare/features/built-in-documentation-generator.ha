// Generate browsable HTML reference docs with:
//   haredoc -F html -o docs .

// Adds sales tax at the given rate to price and returns the total amount.
export fn add_tax(price: f64, rate: f64) f64 = {
	return price * (1.0 + rate);
};

@test fn add_tax_test() void = {
	assert(add_tax(100.0, 0.08) == 108.0);
};
