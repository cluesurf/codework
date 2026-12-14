struct Metrics {
	count  int
	ratio  f64
	active bool
	label  string
}

fn main() {
	metrics := Metrics{}
	println('${metrics.count} ${metrics.ratio} ${metrics.active} "${metrics.label}"')
}
