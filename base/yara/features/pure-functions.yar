rule PureSquareSum
{
    condition:
        // Pure arithmetic over input buffer with zero side effects or mutation
        filesize >= 8 and
        (uint32(0) * uint32(0) + uint32(4) * uint32(4) == 25)
}
