#import <Foundation/Foundation.h>
#include <math.h>

static double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

int main(void) {
    @autoreleasepool {
        double zero = 0.0;
        double infinity = 1.0 / zero;
        double notANumber = zero / zero;
        printf("%.15f isInf=%s isNaN=%s selfUnequal=%s\n",
               circleArea(2.5),
               isinf(infinity) ? "YES" : "NO",
               isnan(notANumber) ? "YES" : "NO",
               (notANumber != notANumber) ? "YES" : "NO");
    }
    return 0;
}
