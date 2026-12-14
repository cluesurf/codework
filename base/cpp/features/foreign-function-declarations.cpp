#include <cstdint>
#include <iostream>

extern "C" std::int32_t abs(std::int32_t value);

int main() {
    std::cout << abs(-42) << ' ' << abs(17) << '\n';
}
