#import <Foundation/Foundation.h>

static NSNull *recordPing(void) {
    return [NSNull null];
}

static BOOL verifyUnit(void) {
    NSNull *done = recordPing();
    return done == [NSNull null];
}

int main(void) {
    @autoreleasepool {
        printf("%s\n", verifyUnit() ? "YES" : "NO");
    }
    return 0;
}
