#import <Foundation/Foundation.h>
#include <math.h>

typedef struct {
    double x;
    double y;
} FloatPair;

typedef FloatPair Point2D;

static double manhattan(Point2D point) {
    return fabs(point.x) + fabs(point.y);
}

int main(void) {
    @autoreleasepool {
        FloatPair raw = {3.0, 4.0};
        printf("%.1f\n", manhattan(raw));
    }
    return 0;
}
