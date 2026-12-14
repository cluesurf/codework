rule BitwiseMaskChecks
{
    condition:
        // maskA = 0x0C (1100), maskB = 0x0A (1010)
        ((0x0C & 0x0A) == 8) and
        ((0x0C | 0x0A) == 14) and
        ((0x0C ^ 0x0A) == 6) and
        (((~0x0C) & 0x0F) == 3)
}
