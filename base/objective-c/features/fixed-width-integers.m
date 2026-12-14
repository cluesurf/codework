#import <Foundation/Foundation.h>
#include <inttypes.h>
#include <stdint.h>

int main(void) {
    @autoreleasepool {
        int8_t small = 127;
        uint16_t port = 65535;
        int64_t counter = 1000000000000LL;
        printf("int8=%d(%zu) uint16=%u(%zu) int64=%" PRId64 "(%zu)\n",
               small, sizeof(small), port, sizeof(port), counter, sizeof(counter));
    }
    return 0;
}
