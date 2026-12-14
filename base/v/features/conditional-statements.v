fn record_sign(n int, mut log []string) {
	if n > 0 {
		log << 'pos'
	} else if n == 0 {
		log << 'zero'
	} else {
		log << 'neg'
	}
}

fn main() {
	mut log := []string{}
	record_sign(4, mut log)
	record_sign(0, mut log)
	record_sign(-9, mut log)
	println(log)
}
