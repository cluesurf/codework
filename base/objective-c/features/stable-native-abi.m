#import <Foundation/Foundation.h>
#include <stdint.h>

typedef struct {
    uint8_t red;
    uint8_t green;
    uint8_t blue;
} Color;

__attribute__((visibility("default")))
uint8_t luminance(Color color) {
    uint32_t weighted = 77U * color.red + 150U * color.green + 29U * color.blue;
    return (uint8_t)(weighted >> 8);
}

int main(void) {
    @autoreleasepool {
        Color gray = {128, 128, 128};
        printf("%u\n", luminance(gray));
    }
    return 0;
}
