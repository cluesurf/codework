#include <stdchecked.h>
#include <stdio.h>

int clamp(int value, int low, int high) _Checked {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

int main(void) {
    printf("%d %d %d\n", clamp(-5, 0, 10), clamp(15, 0, 10), clamp(4, 0, 10));
    return 0;
}
