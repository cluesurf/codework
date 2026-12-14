#include <stddef.h>
#include <stdio.h>

static int first_even(const int *numbers, size_t count) {
    for (size_t index = 0; index < count; index++) {
        if (numbers[index] % 2 == 0) {
            return numbers[index];
        }
    }
    return -1;
}

int main(void) {
    int with_even[] = {1, 3, 8, 10};
    int all_odd[] = {1, 3, 5};
    printf("%d %d\n", first_even(with_even, 4), first_even(all_odd, 3));
    return 0;
}
