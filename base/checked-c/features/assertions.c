#include <assert.h>
#include <stdchecked.h>
#include <stdio.h>

double positive_ratio(double numerator, double denominator) {
    assert(denominator > 0.0);
    return numerator / denominator;
}

int main(void) {
    printf("%.2f\n", positive_ratio(9.0, 2.0));
    return 0;
}
