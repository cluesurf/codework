#import <Foundation/Foundation.h>

static NSString *process(BOOL firstOk, BOOL secondOk) {
    NSString *status = @"ok";
    if (!firstOk) {
        status = @"err1";
        goto cleanup;
    }
    if (!secondOk) {
        status = @"err2";
        goto cleanup;
    }
cleanup:
    return [status stringByAppendingString:@"+cleaned"];
}

int main(void) {
    @autoreleasepool {
        printf("%s | %s\n", process(YES, YES).UTF8String, process(NO, YES).UTF8String);
    }
    return 0;
}
