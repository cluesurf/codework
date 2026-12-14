#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSMutableDictionary<NSString *, NSNumber *> *scores = [@{
            @"ada": @95,
            @"lin": @88,
            @"sam": @91
        } mutableCopy];
        scores[@"lin"] = @92;
        printf("%ld %ld\n",
               (long)scores[@"lin"].integerValue,
               (long)scores[@"ada"].integerValue);
    }
    return 0;
}
