#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSArray<NSNumber *> *primes = @[@2, @3, @5, @7, @11];
        printf("(%lu, %ld, %ld)\n",
               (unsigned long)primes.count,
               (long)primes.firstObject.integerValue,
               (long)primes.lastObject.integerValue);
    }
    return 0;
}
