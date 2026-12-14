#include <stdint.h>
#include <stdio.h>

uint64_t add_asm(uint64_t a, uint64_t b) {
    uint64_t result = a;
#if defined(__x86_64__)
    __asm__("addq %1, %0" : "+r"(result) : "r"(b));
#elif defined(__aarch64__)
    __asm__("add %0, %1, %2" : "=r"(result) : "r"(a), "r"(b));
#else
    result = a + b;
#endif
    return result;
}

int main(void) {
    printf("%llu\n", (unsigned long long)add_asm(19, 23));
    return 0;
}
