#import <Foundation/Foundation.h>

@interface BoundedSlot : NSObject {
    NSCondition *_condition;
    BOOL _hasValue;
    NSInteger _value;
}
- (void)put:(NSInteger)value;
- (NSInteger)take;
@end

@implementation BoundedSlot
- (instancetype)init {
    if ((self = [super init])) { _condition = [[NSCondition alloc] init]; }
    return self;
}
- (void)put:(NSInteger)value {
    [_condition lock];
    while (_hasValue) { [_condition wait]; }
    _value = value;
    _hasValue = YES;
    [_condition signal];
    [_condition unlock];
}
- (NSInteger)take {
    [_condition lock];
    while (!_hasValue) { [_condition wait]; }
    NSInteger result = _value;
    _hasValue = NO;
    [_condition signal];
    [_condition unlock];
    return result;
}
@end

int main(void) {
    @autoreleasepool {
        BoundedSlot *slot = [[BoundedSlot alloc] init];
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_DEFAULT, 0), ^{
            [slot put:99];
        });
        printf("%ld\n", (long)[slot take]);
    }
    return 0;
}
