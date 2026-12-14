rule SteppedRangeProgression
{
    condition:
        // Bounded progression 2, 4, 6, 8, 10 with sum 30
        for all v in (2, 4, 6, 8, 10) : ( v >= 2 and v <= 10 and (v % 2 == 0) ) and
        (2 + 4 + 6 + 8 + 10 == 30)
}
