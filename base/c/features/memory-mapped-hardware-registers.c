#include <stdint.h>
#include <stdio.h>

union UartControl {
    struct {
        uint32_t enable : 1;
        uint32_t baud_divider : 7;
        uint32_t reserved : 24;
    } bits;
    uint32_t raw;
};

static uint32_t configure_uart(volatile union UartControl *reg) {
    union UartControl next = {0};
    next.bits.enable = 1;
    next.bits.baud_divider = 12;
    reg->raw = next.raw;
    return reg->raw;
}

int main(void) {
    volatile union UartControl mmio = {0};
    printf("0x%X\n", configure_uart(&mmio));
    return 0;
}
