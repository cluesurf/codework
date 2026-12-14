module arena_and_bump_allocation;

import std::io;
import std::core::mem::allocator;

struct Node
{
	long id;
	long weight;
}

fn long build_tokens(ArenaAllocator* arena)
{
	Node* first = allocator::new(arena, Node, { 1, 10 });
	Node* second = allocator::new(arena, Node, { 2, 20 });
	Node* third = allocator::new(arena, Node, { 3, 30 });
	return first.weight + second.weight + third.weight;
}

fn void main()
{
	char[256] backing;
	ArenaAllocator arena;
	arena.init(&backing);
	long sum = build_tokens(&arena);
	usz before_reset = arena.used;
	arena.clear();
	io::printfn("sum=%d used=%d after=%d", sum, before_reset, arena.used);
}
