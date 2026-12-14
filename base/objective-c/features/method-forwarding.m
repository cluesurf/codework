#import <Foundation/Foundation.h>

@interface Worker : NSObject
- (NSInteger)compute:(NSInteger)value;
@end
@implementation Worker
- (NSInteger)compute:(NSInteger)value { return value * 10; }
@end

@interface WorkerProxy : NSObject
@property (nonatomic, strong, readonly) Worker *worker;
- (instancetype)initWithWorker:(Worker *)worker;
@end
@implementation WorkerProxy
- (instancetype)initWithWorker:(Worker *)worker {
    if ((self = [super init])) { _worker = worker; }
    return self;
}
- (id)forwardingTargetForSelector:(SEL)selector {
    return [self.worker respondsToSelector:selector] ? self.worker : [super forwardingTargetForSelector:selector];
}
@end

int main(void) {
    @autoreleasepool {
        id proxy = [[WorkerProxy alloc] initWithWorker:[Worker new]];
        printf("%ld\n", (long)[proxy compute:4]);
    }
    return 0;
}
