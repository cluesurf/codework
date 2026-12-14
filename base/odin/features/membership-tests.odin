package main

import "core:fmt"

is_allowed_role :: proc(role: string) -> bool {
	allowed := make(map[string]struct{})
	defer delete(allowed)
	allowed["admin"] = {}
	allowed["editor"] = {}
	allowed["viewer"] = {}
	return role in allowed
}

main :: proc() {
	fmt.println(is_allowed_role("editor"), is_allowed_role("guest"))
}
