// Compile freestanding with zero libc: cc -ffreestanding -nostdlib -O2 -c freestanding-bare-metal-mode.c
#include <stdint.h>

uint32_t add_mmio(uint32_t a, uint32_t b) {
    return a + b;
}
