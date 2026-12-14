#include <cmath>
#include <iomanip>
#include <iostream>

double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

int main() {
    volatile double zero = 0.0;
    double infinity = 1.0 / zero;
    double notANumber = 0.0 / zero;
    std::cout << std::setprecision(17) << circleArea(2.5) << '\n'
              << std::boolalpha << "inf=" << std::isinf(infinity)
              << " nan=" << std::isnan(notANumber)
              << " selfEq=" << (notANumber == notANumber) << '\n';
}
