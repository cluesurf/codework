#include <stddef.h>
#include <stdio.h>

typedef int (*IntOperation)(int);

static int addOne(int value) {
    return value + 1;
}

static int square(int value) {
    return value * value;
}

static int applyAll(const IntOperation *operations, size_t count, int value) {
    for (size_t index = 0; index < count; index++) {
        value = operations[index](value);
    }
    return value;
}

int main(void) {
    IntOperation pipeline[] = {addOne, square};
    printf("%d\n", applyAll(pipeline, 2, 3));
    return 0;
}
