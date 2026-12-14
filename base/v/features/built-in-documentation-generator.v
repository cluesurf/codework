// Generate browsable HTML API docs with: v doc -f html .
module pricing

// add_tax returns price increased by the fractional tax rate.
pub fn add_tax(price f64, rate f64) f64 {
	return price * (1.0 + rate)
}
