#include <stdchecked.h>
#include <stdio.h>

int halvings(int n) _Checked {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        steps += 1;
    }
    return steps;
}

int main(void) {
    printf("%d %d\n", halvings(1), halvings(16));
    return 0;
}
