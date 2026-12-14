#import <Foundation/Foundation.h>

@interface ListPicker<ObjectType> : NSObject
- (ObjectType)firstIn:(NSArray<ObjectType> *)items fallback:(ObjectType)fallback;
@end

@implementation ListPicker
- (id)firstIn:(NSArray *)items fallback:(id)fallback {
    return items.count > 0 ? items.firstObject : fallback;
}
@end

int main(void) {
    @autoreleasepool {
        ListPicker<NSNumber *> *numbers = [ListPicker new];
        ListPicker<NSString *> *strings = [ListPicker new];
        printf("%ld %s\n",
               (long)[numbers firstIn:@[@10, @20] fallback:@0].integerValue,
               [strings firstIn:@[] fallback:@"none"].UTF8String);
    }
    return 0;
}
