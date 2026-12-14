#include <stdint.h>
#include <stdio.h>

int main(void) {
    const char *badge = (const char *)u8"\u03BB \U0001F680";
    const uint32_t scalars[] = U"\u03BB \U0001F680";

    printf("%s\n", badge);
    printf("[0x%04X, 0x%04X, 0x%05X]\n", scalars[0], scalars[1], scalars[2]);
    return 0;
}
