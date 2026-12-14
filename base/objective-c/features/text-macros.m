#import <Foundation/Foundation.h>

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

int main(void) {
    @autoreleasepool {
        printf("%d %d\n", MAX_VALUE(10, 25), MAX_VALUE(3 + 4, 6));
    }
    return 0;
}
