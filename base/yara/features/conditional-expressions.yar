rule TemperatureTier
{
    meta:
        tiers = "hot>=30, mild>=15, cold<15"
    condition:
        filesize >= 1 and
        (
            (uint8(0) >= 30) or
            (uint8(0) >= 15 and uint8(0) < 30) or
            (uint8(0) < 15)
        )
}
