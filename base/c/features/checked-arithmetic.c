#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

#if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 202311L
#if defined(__has_include) && __has_include(<stdckdint.h>)
#include <stdckdint.h>
#define HAS_STDCKDINT 1
#endif
#endif

static bool checkedAddU8(uint8_t left, uint8_t right, uint8_t *result) {
#ifdef HAS_STDCKDINT
    return !ckd_add(result, left, right);
#else
    return !__builtin_add_overflow(left, right, result);
#endif
}

int main(void) {
    uint8_t sum = 0;
    if (checkedAddU8(200, 50, &sum)) printf("ok=%u\n", sum);
    if (!checkedAddU8(250, 10, &sum)) puts("overflow");
    return 0;
}
