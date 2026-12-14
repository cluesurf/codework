#include <stdio.h>

int main(void) {
    unsigned int mask_a = 0xCU;
    unsigned int mask_b = 0xAU;
    unsigned int and_bits = mask_a & mask_b;
    unsigned int or_bits = mask_a | mask_b;
    unsigned int xor_bits = mask_a ^ mask_b;
    unsigned int not_bits = (~mask_a) & 0xFU;
    printf("%u %u %u %u\n", and_bits, or_bits, xor_bits, not_bits);
    return 0;
}
