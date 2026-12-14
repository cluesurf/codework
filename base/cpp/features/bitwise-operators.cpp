#include <iostream>

int main() {
    constexpr unsigned int maskA = 0b1100u;
    constexpr unsigned int maskB = 0b1010u;

    std::cout << "and=" << (maskA & maskB)
              << " or=" << (maskA | maskB)
              << " xor=" << (maskA ^ maskB)
              << " not4=" << ((~maskA) & 0b1111u) << '\n';
}
