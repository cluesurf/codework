#import <Foundation/Foundation.h>

static NSInteger finalScore(void) {
    NSInteger score = 10;
    score = score + 15;
    score = 40;
    return score;
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)finalScore());
    }
    return 0;
}
