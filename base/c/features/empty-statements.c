#include <stddef.h>
#include <stdio.h>

static int sum_non_zero(const int *items, size_t len) {
    int total = 0;
    for (size_t i = 0; i < len; i++) {
        if (items[i] == 0)
            ;
        else
            total += items[i];
    }
    return total;
}

int main(void) {
    int data[] = {0, 4, 0, 6};
    printf("%d\n", sum_non_zero(data, 4));
    return 0;
}
