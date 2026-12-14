#include <iostream>
#include <math.h>

#define SCALE 2

struct Vec2 {
    double x;
    double y;
};

int main() {
    Vec2 offset{3.0 * SCALE, 4.0 * SCALE};
    std::cout << sqrt(81.0) << ' ' << SCALE << ' '
              << sqrt(offset.x * offset.x + offset.y * offset.y) << '\n';
}
