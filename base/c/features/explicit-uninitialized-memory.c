#include <stdint.h>
#include <stdio.h>

int main(void) {
    uint8_t scratch[4];
    for (int i = 0; i < 4; i++) {
        scratch[i] = (uint8_t)(i + 1);
    }
    int sum = 0;
    for (int i = 0; i < 4; i++) {
        sum += scratch[i];
    }
    printf("%d\n", sum);
    return 0;
}
