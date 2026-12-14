#import <Foundation/Foundation.h>

static NSString *logHere(void) {
    return [NSString stringWithFormat:@"%s:%d", __FILE__, __LINE__];
}

int main(void) {
    @autoreleasepool {
        printf("%s\n", logHere().UTF8String);
    }
    return 0;
}
