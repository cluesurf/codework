rule RadixEquivalence
{
    meta:
        target = 42
    condition:
        // Octal 0o52, hexadecimal 0x2A, and decimal 42 all evaluate to 42
        (0o52 == 42) and (0x2A == 42) and (0x2A == 0o52)
}
