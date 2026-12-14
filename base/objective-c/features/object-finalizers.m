#import <Foundation/Foundation.h>

@interface ResourceHandle : NSObject
@property (nonatomic, strong, readonly) NSMutableArray<NSString *> *cleanupLog;
- (instancetype)initWithLog:(NSMutableArray<NSString *> *)cleanupLog;
@end

@implementation ResourceHandle
- (instancetype)initWithLog:(NSMutableArray<NSString *> *)cleanupLog {
    if ((self = [super init])) { _cleanupLog = cleanupLog; }
    return self;
}
- (void)dealloc {
    [_cleanupLog addObject:@"released"];
}
@end

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSString *> *cleanupLog = [NSMutableArray array];
        @autoreleasepool {
            ResourceHandle *handle = [[ResourceHandle alloc] initWithLog:cleanupLog];
            printf("before=%lu ", (unsigned long)handle.cleanupLog.count);
            handle = nil;
        }
        printf("[%s]\n", [cleanupLog componentsJoinedByString:@", "].UTF8String);
    }
    return 0;
}
