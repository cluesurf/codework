#import <Foundation/Foundation.h>
#include <stddef.h>

int main(void) {
    @autoreleasepool {
        int values[4] = {10, 20, 30, 40};
        int *pointer = &values[0];
        int third = *(pointer + 2);
        ptrdiff_t distance = (pointer + 3) - pointer;
        printf("third=%d distance=%td\n", third, distance);
    }
    return 0;
}
