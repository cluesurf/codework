#include <stdint.h>
#include <stdio.h>

union FloatBits {
    float f;
    uint32_t bits;
};

int main(void) {
    union FloatBits fb;
    fb.f = 1.0f;
    printf("0x%08X\n", fb.bits);
    return 0;
}
