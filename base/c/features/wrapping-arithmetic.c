#include <stdint.h>
#include <stdio.h>

static uint8_t wrappingAdd(uint8_t left, uint8_t right) {
    return (uint8_t)((unsigned int)left + (unsigned int)right);
}

static uint8_t wrappingSub(uint8_t left, uint8_t right) {
    return (uint8_t)((unsigned int)left - (unsigned int)right);
}

int main(void) {
    printf("add=%u sub=%u\n", wrappingAdd(250, 10), wrappingSub(2, 5));
    return 0;
}
