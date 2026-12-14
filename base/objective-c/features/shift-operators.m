#import <Foundation/Foundation.h>
#include <stdint.h>

int main(void) {
    @autoreleasepool {
        int32_t leftShift = 3 << 2;
        int32_t arithmeticRight = -16 >> 2;
        uint32_t logicalRight = ((uint32_t)(int32_t)-16) >> 2;
        printf("%d %d %u\n", leftShift, arithmeticRight, logicalRight);
    }
    return 0;
}
