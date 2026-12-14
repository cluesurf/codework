#include <stdio.h>

static int apply_twice(int (*fn)(int), int value) {
    return fn(fn(value));
}

static int add_three(int x) {
    return x + 3;
}

int main(void) {
    int result = apply_twice(add_three, 4);
    printf("%d\n", result);
    return 0;
}
