// Production code typically links GMP (<gmp.h>: mpz_ui_pow_ui, mpz_fac_ui).
#include <stdint.h>
#include <stdio.h>

typedef struct { uint32_t limbs[8]; int length; } BigInt;

static void multiplySmall(BigInt *number, uint32_t factor) {
    uint64_t carry = 0;
    for (int index = 0; index < number->length; index++) {
        uint64_t product = (uint64_t)number->limbs[index] * factor + carry;
        number->limbs[index] = (uint32_t)(product % 1000000000ULL);
        carry = product / 1000000000ULL;
    }
    if (carry > 0) number->limbs[number->length++] = (uint32_t)carry;
}
static void printBigInt(const BigInt *number) {
    printf("%u", number->limbs[number->length - 1]);
    for (int index = number->length - 2; index >= 0; index--) printf("%09u", number->limbs[index]);
    putchar('\n');
}
int main(void) {
    BigInt power = {{1}, 1}, factorial = {{1}, 1};
    for (int step = 0; step < 100; step++) multiplySmall(&power, 2);
    for (uint32_t factor = 2; factor <= 30; factor++) multiplySmall(&factorial, factor);
    printBigInt(&power);
    printBigInt(&factorial);
    return 0;
}
