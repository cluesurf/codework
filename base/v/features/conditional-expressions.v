fn classify(temperature int) string {
	tier := if temperature >= 30 {
		'hot'
	} else if temperature >= 15 {
		'mild'
	} else {
		'cold'
	}
	return tier
}

fn main() {
	println(classify(32))
	println(classify(20))
	println(classify(5))
}
