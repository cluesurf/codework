#include <cuComplex.h>
#include <cstdio>

int main() {
    cuDoubleComplex first = make_cuDoubleComplex(3.0, 4.0);
    cuDoubleComplex second = make_cuDoubleComplex(1.0, -2.0);
    cuDoubleComplex sum = cuCadd(first, second);
    cuDoubleComplex product = cuCmul(first, second);
    double magnitude = cuCabs(first);
    std::printf(
        "sum=%.0f%+.0fi prod=%.0f%+.0fi abs=%.1f\n",
        cuCreal(sum), cuCimag(sum), cuCreal(product), cuCimag(product), magnitude
    );
}
