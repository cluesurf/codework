#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>
#include <uchar.h>

int main(void) {
    char letter = 'A';
    char32_t omega = U'Ω';
    printf("A=%u omega=%u\n", (unsigned)(unsigned char)letter, (uint32_t)omega);
    return 0;
}
