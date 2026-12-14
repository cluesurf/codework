#import <Foundation/Foundation.h>
#include <stdint.h>

int main(void) {
    @autoreleasepool {
        char letter = 'A';
        uint32_t omega = U'\u03A9';
        printf("%u %u\n", (unsigned char)letter, (unsigned int)omega);
    }
    return 0;
}
