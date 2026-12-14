fn main() {
	is_ready := true
	has_error := false
	can_proceed := is_ready && !has_error
	blocked := !is_ready || has_error
	is_bool := typeof(true).name == 'bool'
	// if 1 {} // compile error: non-bool type `int` used as if condition
	println('${can_proceed} ${blocked} ${is_bool}')
}
