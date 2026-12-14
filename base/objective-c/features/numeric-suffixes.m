#import <Foundation/Foundation.h>
#include <stdint.h>

int main(void) {
    @autoreleasepool {
        uint8_t small = UINT8_C(255);
        int64_t wide = 1000LL;
        float ratio = 0.5f;
        printf("small=%zu wide=%zu ratio=%zu\n",
               sizeof(small), sizeof(wide), sizeof(ratio));
    }
    return 0;
}
