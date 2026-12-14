#include <cstddef>
#include <cstdint>
#include <iostream>
#include <type_traits>

struct PacketHeader {
    std::uint8_t tag;
    std::uint8_t flags;
    std::uint16_t length;
};

static_assert(std::is_standard_layout_v<PacketHeader>);
static_assert(sizeof(PacketHeader) == 4);
static_assert(offsetof(PacketHeader, tag) == 0);
static_assert(offsetof(PacketHeader, flags) == 1);
static_assert(offsetof(PacketHeader, length) == 2);

int main() {
    std::cout << sizeof(PacketHeader) << ' '
              << offsetof(PacketHeader, tag) << ','
              << offsetof(PacketHeader, flags) << ','
              << offsetof(PacketHeader, length) << '\n';
}
