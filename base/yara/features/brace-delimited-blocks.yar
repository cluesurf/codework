rule ClampBounds
{
    meta:
        description = "Check integer bounds inside a brace-delimited rule block"
        low = 10
        high = 100
    condition:
        filesize >= 4 and
        (
            (uint32(0) < 10 and 10 == 10) or
            (uint32(0) > 100 and 100 == 100) or
            (uint32(0) >= 10 and uint32(0) <= 100)
        )
}
