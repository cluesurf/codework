#import <Foundation/Foundation.h>

@interface Box<ObjectType> : NSObject
@property (nonatomic, readonly) ObjectType value;
- (instancetype)initWithValue:(ObjectType)value;
@end

@implementation Box
- (instancetype)initWithValue:(id)value {
    if ((self = [super init])) { _value = value; }
    return self;
}
@end

static BOOL sameRuntimeBox(void) {
    Box<NSNumber *> *numberBox = [[Box alloc] initWithValue:@1];
    Box<NSString *> *textBox = [[Box alloc] initWithValue:@"a"];
    return [numberBox class] == [textBox class];
}

int main(void) {
    @autoreleasepool {
        printf("%s\n", sameRuntimeBox() ? "YES" : "NO");
    }
    return 0;
}
