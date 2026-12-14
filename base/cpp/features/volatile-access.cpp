#include <cstdint>
#include <iostream>

int main() {
    std::uint32_t storage = 0;
    volatile std::uint32_t* status_register = &storage;
    *status_register = 0x1;
    *status_register = 0x2;
    std::uint32_t first_read = *status_register;
    std::uint32_t second_read = *status_register;
    std::cout << first_read << ' ' << second_read << '\n';
}
