#include <stdint.h>
#include <stdio.h>

struct Color {
    uint8_t red;
    uint8_t green;
    uint8_t blue;
};

uint8_t luminance(struct Color color) {
    uint32_t weighted = 77U * color.red + 150U * color.green + 29U * color.blue;
    return (uint8_t)(weighted >> 8);
}

int main(void) {
    struct Color gray = {128, 128, 128};
    printf("%u\n", luminance(gray));
    return 0;
}
