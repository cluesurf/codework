package main

import "core:fmt"

Formula_Error :: enum {
	None,
	Div_By_Zero,
}

safe_div :: proc(left, right: int) -> (int, Formula_Error) {
	if right == 0 {
		return 0, .Div_By_Zero
	}
	return left / right, .None
}

eval_formula :: proc(divisor: int) -> (result: int, err: Formula_Error) {
	quotient := safe_div(10, divisor) or_return
	return quotient + 5, .None
}

main :: proc() {
	fmt.println(eval_formula(5))
	fmt.println(eval_formula(0))
}
