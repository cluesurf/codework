#include <stdint.h>
#include <stdio.h>

int main(void) {
    uint32_t backing = 0;
    volatile uint32_t *status_register = &backing;
    *status_register = 0x1u;
    *status_register = 0x2u;
    uint32_t first = *status_register;
    uint32_t second = *status_register;
    printf("%u %u\n", first, second);
    return 0;
}
