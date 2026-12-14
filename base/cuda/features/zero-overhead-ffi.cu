#include <cstdio>

extern "C" double hypot(double x, double y);

int main() {
    std::printf("%.1f %.1f\n", hypot(3.0, 4.0), hypot(5.0, 12.0));
}
