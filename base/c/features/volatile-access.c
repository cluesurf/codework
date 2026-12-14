#include <stdint.h>
#include <stdio.h>

int main(void) {
    uint32_t backing = 0;
    volatile uint32_t *status_register = &backing;
    *status_register = 0x1U;
    *status_register = 0x2U;
    uint32_t first = *status_register;
    uint32_t second = *status_register;
    printf("0x%X 0x%X\n", first, second);
    return 0;
}
