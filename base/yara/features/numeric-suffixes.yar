rule NumericUnitSuffixes
{
    condition:
        // YARA supports KB and MB suffixes directly on integer literals
        filesize >= 1KB and
        filesize <= 2MB and
        uint8(0) == 255 and
        int32(1) == 1000
}
