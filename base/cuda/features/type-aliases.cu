#include <cmath>
#include <cstdio>
#include <utility>

using Point2D = std::pair<double, double>;

double manhattan(Point2D point) {
    return std::abs(point.first) + std::abs(point.second);
}

int main() {
    std::pair<double, double> raw{3.0, 4.0};
    std::printf("%.1f\n", manhattan(raw));
}
