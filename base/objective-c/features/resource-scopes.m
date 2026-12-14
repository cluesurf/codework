#import <Foundation/Foundation.h>

@interface MockLock : NSObject
@property (nonatomic, strong, readonly) NSMutableArray<NSString *> *log;
- (instancetype)initWithLog:(NSMutableArray<NSString *> *)log;
- (void)close;
@end

@implementation MockLock
- (instancetype)initWithLog:(NSMutableArray<NSString *> *)log {
    if ((self = [super init])) { _log = log; [_log addObject:@"acquired"]; }
    return self;
}
- (void)close { [self.log addObject:@"released"]; }
@end

static void releaseLock(MockLock * __strong *lockPointer) {
    [*lockPointer close];
}

static void runScoped(BOOL shouldThrow, NSMutableArray<NSString *> *log) {
    __attribute__((cleanup(releaseLock))) MockLock *lock = [[MockLock alloc] initWithLog:log];
    (void)lock;
    if (shouldThrow) {
        @throw [NSException exceptionWithName:@"ScopeError" reason:@"failed" userInfo:nil];
    }
    [log addObject:@"work"];
}

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSString *> *normalLog = [NSMutableArray array];
        runScoped(NO, normalLog);
        NSMutableArray<NSString *> *failedLog = [NSMutableArray array];
        @try { runScoped(YES, failedLog); } @catch (NSException *ignored) {}
        printf("%s | %s\n",
               [normalLog componentsJoinedByString:@","].UTF8String,
               [failedLog componentsJoinedByString:@","].UTF8String);
    }
    return 0;
}
