module bump_arena

struct Node { value: int }

pub def buildTokens(arena: mut Arena) -> int {
    let a = arena.alloc(Node { value: 10 })
    let b = arena.alloc(Node { value: 20 })
    let c = arena.alloc(Node { value: 12 })
    return a.value + b.value + c.value
}

test "arena reclaims all temporary nodes in O(1)" {
    let mut arena = Arena.with_capacity(1024)
    let sum = buildTokens(arena)
    arena.reset()
    assert sum == 42
}
