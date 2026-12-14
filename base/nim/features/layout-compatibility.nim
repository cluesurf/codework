type
  PacketHeader {.bycopy.} = object
    tag: uint8
    flags: uint8
    length: uint16

echo sizeof(PacketHeader)
echo offsetOf(PacketHeader, tag)
echo offsetOf(PacketHeader, flags)
echo offsetOf(PacketHeader, length)
