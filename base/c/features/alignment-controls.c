#include <stdalign.h>
#include <stdint.h>
#include <stdio.h>

struct CacheLineCounter {
    alignas(64) int64_t count;
};

int main(void) {
    struct CacheLineCounter counter = {.count = 0};
    size_t alignment = alignof(struct CacheLineCounter);
    uintptr_t remainder = ((uintptr_t)&counter) % 64;
    printf("alignof=%zu mod64=%zu\n", alignment, (size_t)remainder);
    return 0;
}
