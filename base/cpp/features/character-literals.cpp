#include <cstdint>
#include <iostream>

int main() {
    char letter = 'A';
    char32_t omega = U'Ω';
    std::cout << static_cast<std::uint32_t>(letter) << ' '
              << static_cast<std::uint32_t>(omega) << '\n';
}
