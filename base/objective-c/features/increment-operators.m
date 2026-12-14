#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSInteger counter = 5;
        NSInteger before = counter++;
        NSInteger after = ++counter;
        printf("before=%ld after=%ld counter=%ld\n",
               (long)before, (long)after, (long)counter);
    }
    return 0;
}
