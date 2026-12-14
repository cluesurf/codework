#include <stdalign.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    alignas(8) int value = 42;
    int *origin = &value;
    uintptr_t tagged = ((uintptr_t)origin) | (uintptr_t)1;
    uintptr_t untagged = tagged & ~(uintptr_t)1;
    ptrdiff_t offset = (ptrdiff_t)(untagged - (uintptr_t)origin);
    int *rebuilt = (int *)((char *)origin + offset);
    printf("%d\n", *rebuilt);
    return 0;
}
