#import <Foundation/Foundation.h>

#define DECLARE_COUNTER(name) NSInteger counter_##name = 0

int main(void) {
    @autoreleasepool {
        DECLARE_COUNTER(hits);
        counter_hits += 1;
        printf("%ld\n", (long)counter_hits);
    }
    return 0;
}
