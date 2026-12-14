#include <math.h>
#include <stdio.h>

static double circle_area(double radius) {
    return 3.141592653589793 * radius * radius;
}

int main(void) {
    volatile double zero = 0.0;
    double area = circle_area(2.5);
    double inf = 1.0 / zero;
    double nan_val = zero / zero;
    printf("%.15f inf=%d nan=%d\n", area, isinf(inf), isnan(nan_val));
    return 0;
}
