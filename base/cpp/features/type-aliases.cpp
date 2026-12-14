#include <cmath>
#include <iostream>
#include <utility>

using Point2D = std::pair<double, double>;

double manhattan(Point2D p) {
    return std::abs(p.first) + std::abs(p.second);
}

int main() {
    std::pair<double, double> plain{3.0, 4.0};
    std::cout << manhattan(plain) << '\n';
}
