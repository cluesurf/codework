#include <cstdio>

int main() {
    unsigned int maskA = 0b1100u;
    unsigned int maskB = 0b1010u;
    unsigned int bitwiseAnd = maskA & maskB;
    unsigned int bitwiseOr = maskA | maskB;
    unsigned int bitwiseXor = maskA ^ maskB;
    unsigned int maskedNot = (~maskA) & 0b1111u;
    std::printf("%u %u %u %u\n", bitwiseAnd, bitwiseOr, bitwiseXor, maskedNot);
}
