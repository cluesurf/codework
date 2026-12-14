fn block_scope_demo() (int, int) {
	total := 10
	mut inner_total := 0
	{
		// V forbids shadowing outer names; scoped_total exists only within this block.
		scoped_total := 25
		inner_total = scoped_total
	}
	return inner_total, total
}

fn main() {
	inner, outer := block_scope_demo()
	println('(${inner}, ${outer})')
}
