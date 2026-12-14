#import <Foundation/Foundation.h>

static NSInteger countLongWords(NSArray<NSString *> *words) {
    NSInteger count = 0;
    NSUInteger length = 0;
    for (NSString *word in words) {
        if ((length = word.length) > 3) {
            count++;
        }
    }
    return count;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)countLongWords(@[@"cat", @"apple", @"dog", @"banana"]),
               (long)countLongWords(@[@"a", @"to", @"be"]));
    }
    return 0;
}
