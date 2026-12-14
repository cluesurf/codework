package main

import "core:fmt"

Dynamic_Value :: union {
	int,
	string,
	bool,
}

describe_any :: proc(obj: Dynamic_Value) -> int {
	#partial switch v in obj {
	case int:
		return v * 2
	case string:
		return len(v)
	case:
		return 0
	}
}

main :: proc() {
	fmt.println(describe_any(21), describe_any("hello"), describe_any(true))
}
