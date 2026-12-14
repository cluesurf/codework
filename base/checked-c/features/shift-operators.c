#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    int left = 3 << 2;
    int arith_right = -16 >> 2;
    uint32_t logical_right = ((uint32_t)(int32_t)-16) >> 2;
    printf("%d %d %u\n", left, arith_right, logical_right);
    return 0;
}
