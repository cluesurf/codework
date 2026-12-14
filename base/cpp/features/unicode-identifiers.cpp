#include <iomanip>
#include <iostream>

double circleArea(double radius) {
    constexpr double π = 3.14159;
    double δ = radius * radius;
    return π * δ;
}

int main() {
    std::cout << std::fixed << std::setprecision(5)
              << circleArea(2.0) << ' ' << circleArea(1.0) << '\n';
}
