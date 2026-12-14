#include <stdchecked.h>
#include <stdio.h>

// Returns twice the given integer inside a checked scope
int double_value(int n) _Checked {
    return 2 * n; // Multiply by 2 directly
}

int main(void) {
    printf("%d\n", double_value(21)); // Prints 42
    return 0;
}
