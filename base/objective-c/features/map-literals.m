#import <Foundation/Foundation.h>

static NSNumber *lookupPort(NSString *service) {
    NSDictionary<NSString *, NSNumber *> *ports = @{
        @"http": @80,
        @"https": @443,
        @"ssh": @22
    };
    return ports[service];
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)lookupPort(@"https").integerValue,
               (long)lookupPort(@"ssh").integerValue);
    }
    return 0;
}
