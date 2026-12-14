#include <cstdint>
#include <iostream>

struct PacketFlags {
    std::uint8_t version : 3;
    std::uint8_t priority : 2;
    std::uint8_t active : 1;
};

int main() {
    PacketFlags flags{5, 3, 1};
    std::cout << '(' << +flags.version << ", " << +flags.priority << ", " << +flags.active
              << ") size=" << sizeof(PacketFlags) << '\n';
}
