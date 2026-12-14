#import <Foundation/Foundation.h>

@interface TrackedBuffer : NSObject
@property (nonatomic, copy, readonly) NSString *label;
@property (nonatomic, strong, readonly) NSMutableArray<NSString *> *log;
- (instancetype)initWithLabel:(NSString *)label log:(NSMutableArray<NSString *> *)log;
@end

@implementation TrackedBuffer
- (instancetype)initWithLabel:(NSString *)label log:(NSMutableArray<NSString *> *)log {
    if ((self = [super init])) { _label = [label copy]; _log = log; }
    return self;
}
- (void)dealloc {
    [_log addObject:[NSString stringWithFormat:@"deinit:%@", _label]];
}
@end

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSString *> *log = [NSMutableArray array];
        TrackedBuffer *first = [[TrackedBuffer alloc] initWithLabel:@"alpha" log:log];
        TrackedBuffer *second = first;
        first = nil;
        printf("alive=%s afterFirst=%lu ", second.label.UTF8String, (unsigned long)log.count);
        second = nil;
        printf("afterSecond=%s\n", [log componentsJoinedByString:@","].UTF8String);
    }
    return 0;
}
