#include <stddef.h>
#include <stdio.h>

static int sum_positive(const int *items, size_t count) {
    int total = 0;
    for (size_t index = 0; index < count; index++) {
        if (items[index] < 0) {
            continue;
        }
        total += items[index];
    }
    return total;
}

int main(void) {
    int items[] = {3, -1, 4, -2, 5};
    int negatives[] = {-5, -1};
    printf("%d %d\n", sum_positive(items, 5), sum_positive(negatives, 2));
    return 0;
}
