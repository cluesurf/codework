struct PacketHeader {
    tag : uint8
    flags : uint8
    length : uint16
}

print(
    terralib.sizeof(PacketHeader),
    terralib.offsetof(PacketHeader, "tag"),
    terralib.offsetof(PacketHeader, "flags"),
    terralib.offsetof(PacketHeader, "length")
)
