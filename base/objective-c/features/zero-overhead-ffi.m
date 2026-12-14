#import <Foundation/Foundation.h>
#include <math.h>

int main(void) {
    @autoreleasepool {
        printf("%.1f %.1f\n", hypot(3.0, 4.0), hypot(5.0, 12.0));
    }
    return 0;
}
