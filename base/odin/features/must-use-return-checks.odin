package main

import "core:fmt"

Save_Error :: enum {
	None,
	Invalid_Id,
}

@(require_results)
save_record :: proc(id: int) -> (bool, Save_Error) {
	if id <= 0 {
		return false, .Invalid_Id
	}
	return true, .None
}

main :: proc() {
	// A bare `save_record(1)` call is rejected at compile time due to @(require_results).
	saved, err := save_record(1)
	fmt.println(saved, err)
}
