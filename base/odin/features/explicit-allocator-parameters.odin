package main

import "core:fmt"
import "core:mem"
import "core:strings"

join_with_dash :: proc(allocator: mem.Allocator, left, right: string) -> (string, mem.Allocator_Error) {
	return strings.concatenate({left, "-", right}, allocator)
}

main :: proc() {
	ok_buffer: [64]byte
	ok_arena: mem.Arena
	mem.arena_init(&ok_arena, ok_buffer[:])
	joined, ok_err := join_with_dash(mem.arena_allocator(&ok_arena), "foo", "bar")
	fmt.println(joined, ok_err)

	tiny_buffer: [2]byte
	tiny_arena: mem.Arena
	mem.arena_init(&tiny_arena, tiny_buffer[:])
	_, oom_err := join_with_dash(mem.arena_allocator(&tiny_arena), "foo", "bar")
	fmt.println(oom_err)
}
