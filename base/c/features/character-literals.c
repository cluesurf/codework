#include <stdint.h>
#include <stdio.h>

int main(void) {
    char letter = 'A';
    uint32_t omega = U'\u03A9';
    printf("%u %u\n", (unsigned char)letter, (unsigned int)omega);
    return 0;
}
