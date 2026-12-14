#include <math.h>
#include <stdio.h>

static double callHypot(double side_a, double side_b) {
    return hypot(side_a, side_b);
}

int main(void) {
    printf("%.1f %.1f\n", callHypot(3.0, 4.0), callHypot(5.0, 12.0));
    return 0;
}
