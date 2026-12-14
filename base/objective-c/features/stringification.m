#import <Foundation/Foundation.h>

#define SHOW_EXPR(expression) [NSString stringWithFormat:@"%s = %d", #expression, (expression)]

int main(void) {
    @autoreleasepool {
        printf("%s | %s\n",
               SHOW_EXPR(2 + 3).UTF8String,
               SHOW_EXPR(4 * 5).UTF8String);
    }
    return 0;
}
