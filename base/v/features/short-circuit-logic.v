struct Probe {
mut:
	count int
}

fn safe_divides(divisor int, dividend int) bool {
	return divisor != 0 && (dividend % divisor == 0)
}

fn (mut probe Probe) side_effect() bool {
	probe.count++
	return true
}

fn main() {
	mut probe := Probe{}
	divisible := safe_divides(0, 10)
	short_circuited := true || probe.side_effect()
	println('divisible=${divisible} result=${short_circuited} count=${probe.count}')
}
