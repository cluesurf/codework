#import <Foundation/Foundation.h>

static NSUInteger totalCharacters(NSArray<NSString *> *words) {
    NSUInteger total = 0;
    for (NSString *word in words) {
        total += word.length;
    }
    return total;
}

int main(void) {
    @autoreleasepool {
        printf("%lu %lu\n",
               (unsigned long)totalCharacters(@[@"ant", @"bear", @"cat"]),
               (unsigned long)totalCharacters(@[]));
    }
    return 0;
}
