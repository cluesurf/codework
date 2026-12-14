#import <Foundation/Foundation.h>

@interface NSNumber (Parity)
- (BOOL)isEvenNumber;
@end

@implementation NSNumber (Parity)
- (BOOL)isEvenNumber {
    return (self.integerValue % 2) == 0;
}
@end

int main(void) {
    @autoreleasepool {
        printf("4=%s 7=%s\n",
               [@4 isEvenNumber] ? "YES" : "NO",
               [@7 isEvenNumber] ? "YES" : "NO");
    }
    return 0;
}
