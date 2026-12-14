#include <iostream>

int main() {
    constexpr int binary = 0b101010;
    constexpr int octal = 052;
    constexpr int hexadecimal = 0x2A;
    static_assert(binary == 42 && octal == 42 && hexadecimal == 42);
    std::cout << binary << ' ' << octal << ' ' << hexadecimal << '\n';
}
