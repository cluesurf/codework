#import <Foundation/Foundation.h>

static NSInteger halvings(NSInteger number) {
    NSInteger steps = 0;
    while (number > 1) {
        number /= 2;
        steps += 1;
    }
    return steps;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n", (long)halvings(16), (long)halvings(1));
    }
    return 0;
}
