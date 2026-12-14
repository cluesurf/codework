#include <cstdint>
#include <iomanip>
#include <iostream>
#include <string_view>

int main() {
    constexpr std::string_view utf8Badge = "\u03BB \U0001F680";
    constexpr std::u32string_view badge = U"\u03BB \U0001F680";
    std::cout << utf8Badge << " ->";
    for (char32_t scalar : badge) {
        std::cout << " 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(scalar);
    }
    std::cout << '\n';
}
