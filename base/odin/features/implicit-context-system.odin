package main

import "core:fmt"
import "core:mem"
import "core:strings"

Counting_Allocator :: struct {
	backing: mem.Allocator,
	count:   int,
}

counting_alloc_proc :: proc(
	allocator_data: rawptr,
	mode: mem.Allocator_Mode,
	size, alignment: int,
	old_memory: rawptr,
	old_size: int,
	location := #caller_location,
) -> ([]byte, mem.Allocator_Error) {
	state := cast(^Counting_Allocator)allocator_data
	if mode == .Alloc || mode == .Alloc_Non_Zeroed {
		state.count += 1
	}
	return state.backing.procedure(state.backing.data, mode, size, alignment, old_memory, old_size, location)
}

allocate_tag :: proc(name: string) -> string {
	return strings.concatenate({"tag:", name})
}

main :: proc() {
	counter := Counting_Allocator{backing = context.allocator}
	counting := mem.Allocator{procedure = counting_alloc_proc, data = &counter}
	{
		context.allocator = counting
		alpha := allocate_tag("alpha")
		defer delete(alpha)
		fmt.println(alpha, "allocations:", counter.count)
	}
	beta := allocate_tag("beta")
	defer delete(beta)
	fmt.println(beta, "allocations:", counter.count)
}
