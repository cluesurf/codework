rule FixedWidthIntegerReads
{
    condition:
        // Explicit 1-byte, 2-byte, and 4-byte fixed-width buffer readers
        filesize >= 7 and
        int8(0) == 127 and
        uint16(1) == 65535 and
        uint32(3) == 1000000
}
