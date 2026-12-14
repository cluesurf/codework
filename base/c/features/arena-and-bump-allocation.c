#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

struct Arena { uint8_t buf[256]; size_t offset; };
struct Node { int64_t id; int64_t value; };

static void *arena_alloc(struct Arena *arena, size_t size) {
    void *ptr = arena->buf + arena->offset;
    arena->offset += size;
    return ptr;
}

int main(void) {
    struct Arena arena = {0};
    struct Node *a = arena_alloc(&arena, sizeof(*a));
    struct Node *b = arena_alloc(&arena, sizeof(*b));
    struct Node *c = arena_alloc(&arena, sizeof(*c));
    a->value = 10; b->value = 20; c->value = 30;
    printf("sum=%lld used=%zu ", (long long)(a->value + b->value + c->value), arena.offset);
    arena.offset = 0;
    printf("after=%zu\n", arena.offset);
    return 0;
}
