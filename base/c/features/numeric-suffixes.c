#include <stdint.h>
#include <stdio.h>

int main(void) {
    uint8_t small = UINT8_C(255);
    int64_t wide = 1000LL;
    float ratio = 0.5f;
    unsigned long flags = 0xFFUL;

    printf("small=%zu wide=%zu ratio=%zu flags=%zu\n",
           sizeof(small), sizeof(wide), sizeof(ratio), sizeof(flags));
    return 0;
}
