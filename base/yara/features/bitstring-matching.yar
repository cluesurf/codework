rule PacketBitstringMatch
{
    strings:
        $packet = { 63 01 FF }
    condition:
        $packet at 0 and
        ((uint8(0) >> 4) == 6) and
        ((uint8(0) & 0x0F) == 3) and
        (uint8(1) == 0x01) and
        (uint8(2) == 0xFF)
}
