#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    uint8_t small = 255u;
    int64_t wide = 1000LL;
    float ratio = 0.5f;
    printf("%u %lld %.1f\n", small, (long long)wide, ratio);
    return 0;
}
