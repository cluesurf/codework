#import <Foundation/Foundation.h>
#include <stdint.h>

typedef union {
    float number;
    uint32_t bits;
} FloatBits;

int main(void) {
    @autoreleasepool {
        FloatBits value = { .number = 1.0f };
        printf("0x%08X size=%zu\n", value.bits, sizeof(FloatBits));
    }
    return 0;
}
