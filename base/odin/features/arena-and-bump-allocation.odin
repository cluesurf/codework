package main

import "core:fmt"
import "core:mem"

Node :: struct {
	id:    i64,
	value: i64,
}

build_tokens :: proc(arena: ^mem.Arena) -> [3]^Node {
	alloc := mem.arena_allocator(arena)
	nodes: [3]^Node
	for i in 0 ..< 3 {
		node, _ := new(Node, alloc)
		node^ = Node{id = i64(i + 1), value = i64((i + 1) * 10)}
		nodes[i] = node
	}
	return nodes
}

main :: proc() {
	backing: [256]byte
	arena: mem.Arena
	mem.arena_init(&arena, backing[:])
	nodes := build_tokens(&arena)
	fmt.println(nodes[0].value, nodes[1].value, nodes[2].value, "used:", arena.offset)
	free_all(mem.arena_allocator(&arena))
	fmt.println("after reset used:", arena.offset)
}
