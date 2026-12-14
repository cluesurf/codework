#include <stdio.h>

static int base = 10;

static int addBase(int value) {
    return value + base;
}

static int runWithLocalBase(void) {
    int base = 100;
    (void)base;
    return addBase(5);
}

int main(void) {
    printf("%d\n", runWithLocalBase());
    return 0;
}
