fn format_row(label string, value f64) string {
	row := '${label:-6}=${value:.2f}'
	return row
}

fn main() {
	println(format_row('pi', 3.14159))
	println(format_row('e', 2.71828))
}
