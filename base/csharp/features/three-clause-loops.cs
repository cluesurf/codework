using System;

static int SumPowersBelow(int limit)
{
    int total = 0;
    for (int value = 1; value < limit; value *= 2)
    {
        total += value;
    }
    return total;
}

Console.WriteLine(SumPowersBelow(100));
Console.WriteLine(SumPowersBelow(10));
