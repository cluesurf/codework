library "layout_compatibility";
import Cpp inline """
#include <cstddef>
#include <cstdint>
struct PacketHeader {
  uint8_t tag;
  uint8_t flags;
  uint16_t length;
};
static_assert(sizeof(PacketHeader) == 4);
static_assert(offsetof(PacketHeader, tag) == 0);
static_assert(offsetof(PacketHeader, flags) == 1);
static_assert(offsetof(PacketHeader, length) == 2);
""";

fn MakePacketHeader() -> Cpp.PacketHeader {
  return {.tag = 1, .flags = 2, .length = 64};
}
