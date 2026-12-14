rule VerifiedBoundedHeaderLoop
{
    condition:
        // Bounded 8-step loop is statically verified; YARA forbids unbounded while loops
        filesize >= 8 and
        for all i in (0..7) : ( uint8(i) != 0x00 )
}
