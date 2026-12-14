rule BitShiftOperations
{
    condition:
        ((3 << 2) == 12) and
        ((-16 >> 2) == -4) and
        (((0xFFFFFFF0 >> 2) & 0x3FFFFFFF) == 1073741820)
}
