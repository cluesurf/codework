fn is_weekend(day string) bool {
	return match day {
		'Sat', 'Sun' { true }
		else { false }
	}
}

fn main() {
	println(is_weekend('Sat'))
	println(is_weekend('Sun'))
	println(is_weekend('Mon'))
}
