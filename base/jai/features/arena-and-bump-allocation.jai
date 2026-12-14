#import "Basic";

Node :: struct { id: s64; value: s64; }

Bump_Arena :: struct {
    buffer: [256] u8;
    used:   s64;
}

arena_alloc :: (arena: *Bump_Arena, $T: Type) -> *T {
    assert(arena.used + size_of(T) <= arena.buffer.count);
    ptr := cast(*T) *arena.buffer[arena.used];
    arena.used += size_of(T);
    return ptr;
}

build_tokens :: (arena: *Bump_Arena) -> [3] *Node {
    nodes: [3] *Node;
    for i: 0..2 {
        node := arena_alloc(arena, Node);
        <<node = .{ id = i + 1, value = (i + 1) * 10 };
        nodes[i] = node;
    }
    return nodes;
}

main :: () {
    arena: Bump_Arena;
    nodes := build_tokens(*arena);
    print("% % % used=%\n", nodes[0].value, nodes[1].value, nodes[2].value, arena.used);
    arena.used = 0;
    print("after_reset=%\n", arena.used);
}
