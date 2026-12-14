#include <stdarg.h>
#include <stdio.h>

static int sumAll(int count, ...) {
    va_list arguments;
    va_start(arguments, count);
    int total = 0;
    for (int index = 0; index < count; index++) {
        total += va_arg(arguments, int);
    }
    va_end(arguments);
    return total;
}

int main(void) {
    printf("%d %d\n", sumAll(4, 1, 2, 3, 4), sumAll(0));
    return 0;
}
