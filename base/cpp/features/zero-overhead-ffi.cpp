#include <iostream>

extern "C" double hypot(double x, double y);

int main() {
    std::cout << hypot(3.0, 4.0) << ' ' << hypot(5.0, 12.0) << '\n';
}
