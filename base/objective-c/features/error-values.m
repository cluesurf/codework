#import <Foundation/Foundation.h>

@interface EvalValue : NSObject
@property (nonatomic, readonly) double number;
@property (nonatomic, readonly, nullable) NSError *error;
- (instancetype)initWithNumber:(double)number error:(nullable NSError *)error;
@end

@implementation EvalValue
- (instancetype)initWithNumber:(double)number error:(nullable NSError *)error {
    if ((self = [super init])) { _number = number; _error = error; }
    return self;
}
@end

static EvalValue *safeDivide(double left, double right) {
    if (right == 0.0) {
        return [[EvalValue alloc] initWithNumber:0.0 error:[NSError errorWithDomain:@"#DIV/0!" code:1 userInfo:nil]];
    }
    return [[EvalValue alloc] initWithNumber:left / right error:nil];
}

static EvalValue *safeAdd(EvalValue *left, EvalValue *right) {
    if (left.error != nil) { return left; }
    if (right.error != nil) { return right; }
    return [[EvalValue alloc] initWithNumber:left.number + right.number error:nil];
}

int main(void) {
    @autoreleasepool {
        EvalValue *five = [[EvalValue alloc] initWithNumber:5.0 error:nil];
        EvalValue *ok = safeAdd(safeDivide(10.0, 5.0), five);
        EvalValue *failed = safeAdd(safeDivide(10.0, 0.0), five);
        printf("%.0f %s\n", ok.number, failed.error.domain.UTF8String);
    }
    return 0;
}
