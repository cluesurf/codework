#include <cstdint>
#include <iostream>

int main() {
    std::int8_t small = 127;
    std::uint16_t port = 65535;
    std::int64_t counter = 1'000'000'000'000LL;

    static_assert(sizeof(small) == 1);
    static_assert(sizeof(port) == 2);
    static_assert(sizeof(counter) == 8);

    std::cout << static_cast<int>(small) << " (" << sizeof(small) << "B), "
              << port << " (" << sizeof(port) << "B), "
              << counter << " (" << sizeof(counter) << "B)\n";
}
