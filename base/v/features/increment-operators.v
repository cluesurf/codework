fn main() {
	mut counter := 5
	// V's ++ is a postfix statement only, never an expression or prefix operator.
	before := counter
	counter++
	counter++
	after := counter
	println('${before} ${after} ${counter}')
}
