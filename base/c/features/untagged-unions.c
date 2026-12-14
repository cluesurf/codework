#include <stdint.h>
#include <stdio.h>

union FloatBits {
    float f;
    uint32_t bits;
};

int main(void) {
    union FloatBits value;
    value.f = 1.0f;
    printf("0x%08X size=%zu\n", value.bits, sizeof(value));
    return 0;
}
