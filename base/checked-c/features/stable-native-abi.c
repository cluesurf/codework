#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

struct Color {
    uint8_t red;
    uint8_t green;
    uint8_t blue;
};

uint8_t luminance(struct Color color) _Checked {
    return (uint8_t)((color.red + color.green + color.blue) / 3u);
}

int main(void) {
    struct Color gray = { 128, 128, 128 };
    printf("%u\n", luminance(gray));
    return 0;
}
