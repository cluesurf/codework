#include <complex.h>
#include <stdio.h>

int main(void) {
    double complex first = CMPLX(3.0, 4.0);
    double complex second = CMPLX(1.0, -2.0);
    double complex sum = first + second;
    double complex product = first * second;
    double magnitude = cabs(first);

    printf("sum=%.0f%+.0fi\n", creal(sum), cimag(sum));
    printf("product=%.0f%+.0fi\n", creal(product), cimag(product));
    printf("abs=%.1f\n", magnitude);
    return 0;
}
