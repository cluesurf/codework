#import <Foundation/Foundation.h>
#include <stdint.h>

static uint64_t addAsm(uint64_t left, uint64_t right) {
    uint64_t result = 0;
#if defined(__aarch64__)
    __asm__("add %0, %1, %2" : "=r"(result) : "r"(left), "r"(right));
#elif defined(__x86_64__)
    result = left;
    __asm__("addq %1, %0" : "+r"(result) : "r"(right) : "cc");
#else
    result = left + right;
#endif
    return result;
}

int main(void) {
    @autoreleasepool {
        printf("%llu\n", (unsigned long long)addAsm(19, 23));
    }
    return 0;
}
