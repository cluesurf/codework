#import <Foundation/Foundation.h>

static void bumpSlot(NSInteger *counts, NSInteger (^getIndex)(void)) {
    counts[getIndex()] += 5;
}

int main(void) {
    @autoreleasepool {
        NSInteger counts[2] = {10, 20};
        __block NSInteger callCounter = 0;
        bumpSlot(counts, ^NSInteger {
            callCounter += 1;
            return 1;
        });
        printf("[%ld, %ld] calls=%ld\n",
               (long)counts[0], (long)counts[1], (long)callCounter);
    }
    return 0;
}
