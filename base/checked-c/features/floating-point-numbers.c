#include <math.h>
#include <stdchecked.h>
#include <stdio.h>

double circle_area(double radius) _Checked {
    return 3.141592653589793 * radius * radius;
}

int main(void) {
    double inf = 1.0 / 0.0;
    double nan_val = 0.0 / 0.0;
    printf("area=%.6f isinf=%d nan_ne_self=%d\n",
           circle_area(2.5), isinf(inf), nan_val != nan_val);
    return 0;
}
