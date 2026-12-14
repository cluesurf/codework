#import <Foundation/Foundation.h>

static void runWithCleanup(BOOL shouldFail, NSMutableArray<NSString *> *log) {
    @try {
        [log addObject:@"open"];
        if (shouldFail) {
            @throw [NSException exceptionWithName:@"WorkFailed" reason:@"boom" userInfo:nil];
        }
    } @finally {
        [log addObject:@"closed"];
    }
}

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSString *> *normalLog = [NSMutableArray array];
        runWithCleanup(NO, normalLog);
        NSMutableArray<NSString *> *failedLog = [NSMutableArray array];
        @try { runWithCleanup(YES, failedLog); } @catch (NSException *ignored) {}
        printf("%s | %s\n",
               [normalLog componentsJoinedByString:@","].UTF8String,
               [failedLog componentsJoinedByString:@","].UTF8String);
    }
    return 0;
}
