#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

static void explicit_zeroize(void *ptr, size_t len) {
    volatile uint8_t *bytes = (volatile uint8_t *)ptr;
    for (size_t i = 0; i < len; i++) {
        bytes[i] = 0;
    }
}

int main(void) {
    uint8_t key_buf[32];
    uint8_t tag = 0;
    for (size_t i = 0; i < 32; i++) {
        key_buf[i] = (uint8_t)(i + 1);
        tag ^= key_buf[i];
    }
    explicit_zeroize(key_buf, sizeof(key_buf));
    printf("tag=%u first=%u\n", tag, key_buf[0]);
    return 0;
}
