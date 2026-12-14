#include <cstdint>
#include <cstdio>

struct PacketFlags {
    std::uint8_t version : 3;
    std::uint8_t priority : 2;
    std::uint8_t active : 1;
};

int main() {
    PacketFlags flags{5, 3, 1};
    static_assert(sizeof(PacketFlags) == 1);
    std::printf(
        "version=%u priority=%u active=%u bytes=%zu\n",
        flags.version, flags.priority, flags.active, sizeof(flags)
    );
}
