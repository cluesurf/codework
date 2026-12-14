package main

import "base:intrinsics"
import "core:fmt"
import "core:reflect"

User :: struct {
	id:   int,
	name: string,
}

field_names :: proc($T: typeid) -> []string {
	return reflect.struct_field_names(T)
}

field_count :: proc($T: typeid) -> int {
	return intrinsics.type_struct_field_count(T)
}

main :: proc() {
	fmt.println(field_names(User), "count:", field_count(User))
}
