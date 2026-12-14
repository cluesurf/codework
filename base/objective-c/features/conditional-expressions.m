#import <Foundation/Foundation.h>

static NSString *classify(NSInteger temperature) {
    NSString * const tier = (temperature >= 30) ? @"hot" : (temperature >= 15) ? @"mild" : @"cold";
    return tier;
}

int main(void) {
    @autoreleasepool {
        printf("%s %s %s\n",
               classify(32).UTF8String,
               classify(20).UTF8String,
               classify(5).UTF8String);
    }
    return 0;
}
