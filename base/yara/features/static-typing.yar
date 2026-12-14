rule StaticTypedLineTotal
{
    meta:
        unit_price = 15
        quantity = 3
    condition:
        // YARA statically type-checks integer arithmetic and rejects string * int
        filesize >= 8 and
        (uint32(0) * uint32(4) == 45)
}
