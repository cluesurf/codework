#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        BOOL isReady = YES;
        BOOL hasError = NO;
        BOOL canProceed = isReady && !hasError;
        BOOL shouldStop = !isReady || hasError;
        BOOL comparison = NO || (3 > 5);
        BOOL fromInteger = (BOOL)1;
        printf("%s %s %s %s\n",
               canProceed ? "YES" : "NO",
               shouldStop ? "YES" : "NO",
               comparison ? "YES" : "NO",
               fromInteger ? "YES" : "NO");
    }
    return 0;
}
