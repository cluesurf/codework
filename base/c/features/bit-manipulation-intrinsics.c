#include <stdint.h>
#include <stdio.h>

static void inspect_bits(uint32_t value) {
    int popcount = __builtin_popcount(value);
    int leading_zeros = value ? __builtin_clz(value) : 32;
    uint32_t rotated = (value << 4) | (value >> 28);
    printf("pop=%d clz=%d rot=0x%08X\n", popcount, leading_zeros, rotated);
}

int main(void) {
    inspect_bits(0x000000F5U);
    return 0;
}
