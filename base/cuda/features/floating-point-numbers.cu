#include <cmath>
#include <cstdio>

__host__ __device__ double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

int main() {
    volatile double zero = 0.0;
    double area = circleArea(2.5);
    double infinityValue = 1.0 / zero;
    double nanValue = zero / zero;
    std::printf(
        "area=%.15f isinf=%d isnan=%d selfEq=%d\n",
        area, std::isinf(infinityValue), std::isnan(nanValue), nanValue == nanValue
    );
}
