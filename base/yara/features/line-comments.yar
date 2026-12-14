// Full-line comment above DoubleValueCheck rule
rule DoubleValueCheck
{
    meta:
        expected = 42
    condition:
        filesize >= 4 and
        (uint32(0) * 2 == 42) // Multiply the 32-bit input integer by 2
}
