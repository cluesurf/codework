#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    unsigned mask_a = 0b1100u;
    unsigned mask_b = 0b1010u;
    unsigned bit_and = mask_a & mask_b;
    unsigned bit_or = mask_a | mask_b;
    unsigned bit_xor = mask_a ^ mask_b;
    unsigned bit_not = (~mask_a) & 0xFu;
    printf("%u %u %u %u\n", bit_and, bit_or, bit_xor, bit_not);
    return 0;
}
