#include <cstdint>
#include <iostream>

extern "C" std::int32_t computeTotal(std::int32_t a, std::int32_t b) asm("math_sum_v1");

std::int32_t computeTotal(std::int32_t a, std::int32_t b) {
    return a + b;
}

int main() {
    std::cout << computeTotal(11, 9) << '\n';
}
