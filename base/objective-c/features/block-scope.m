#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSInteger total = 10;
        NSInteger innerTotal = 0;
        {
            NSInteger total = 25;
            innerTotal = total;
        }
        printf("(%ld, %ld)\n", (long)innerTotal, (long)total);
    }
    return 0;
}
