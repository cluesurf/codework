#include <stdint.h>
#include <stdio.h>

int main(void) {
    int32_t left_shifted = 3 << 2;
    int32_t arithmetic_right = ((int32_t)-16) >> 2;
    uint32_t logical_right = ((uint32_t)(int32_t)-16) >> 2;

    printf("left=%d arithmetic=%d logical=%u\n",
           left_shifted, arithmetic_right, logical_right);
    return 0;
}
