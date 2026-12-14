#include <complex>
#include <iostream>

int main() {
    using namespace std::complex_literals;
    std::complex<double> first = 3.0 + 4.0i;
    std::complex<double> second = 1.0 - 2.0i;

    auto sum = first + second;
    auto product = first * second;
    double magnitude = std::abs(first);

    std::cout << sum << ' ' << product << " abs=" << magnitude << '\n';
}
