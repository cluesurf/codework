#include <stdalign.h>
#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

struct CacheLineCounter {
    _Alignas(64) int64_t count;
};

int main(void) {
    struct CacheLineCounter counter = { .count = 7 };
    uintptr_t addr = (uintptr_t)&counter;
    printf("align=%zu mod64=%zu\n", alignof(struct CacheLineCounter), (size_t)(addr % 64));
    return 0;
}
