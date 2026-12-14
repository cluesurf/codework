#include <stdio.h>

static int halvings(int value) {
    int steps = 0;
    while (value > 1) {
        value /= 2;
        steps++;
    }
    return steps;
}

int main(void) {
    printf("%d %d\n", halvings(16), halvings(1));
    return 0;
}
