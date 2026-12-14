// RyuJIT tiers hot loops from Tier-0 to optimized native machine code at runtime.
using System;

static long SumStep(int limit)
{
    long total = 0;
    for (int value = 1; value <= limit; value++) total += value;
    return total;
}

Console.WriteLine(SumStep(100_000));
