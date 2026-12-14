#include <stddef.h>
#include <stdio.h>

static int sum_non_zero(const int *items, size_t len) {
    int total = 0;
    for (size_t i = 0; i < len; i++) {
        if (i + 8 < len) {
            __builtin_prefetch(&items[i + 8], 0, 1);
        }
        if (__builtin_expect(items[i] != 0, 1)) {
            total += items[i];
        }
    }
    return total;
}

int main(void) {
    int items[] = {3, 0, 5, 2, 0, 10};
    printf("%d\n", sum_non_zero(items, 6));
    return 0;
}
