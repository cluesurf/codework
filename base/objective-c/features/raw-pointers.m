#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        int count = 10;
        int *pointer = &count;
        *pointer = 25;
        printf("%d\n", count);
    }
    return 0;
}
