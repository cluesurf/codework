rule BigEndianPortHeader
{
    condition:
        // Reads explicit big-endian 16-bit integer 0x1F90 (8080) as [0x1F, 0x90]
        filesize >= 2 and
        uint16be(0) == 0x1F90 and
        uint8(0) == 0x1F and
        uint8(1) == 0x90
}
