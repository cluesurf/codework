package main

import "core:fmt"

main :: proc() {
	is_ready := true
	has_error := false
	// Odin rejects integers where bool is expected (e.g., `if 1 {}` fails to compile).
	is_bool := typeid_of(type_of(is_ready)) == typeid_of(bool)
	fmt.println(is_ready && !has_error, !is_ready || has_error, is_bool)
}
