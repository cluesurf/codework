using System;

static int SumAll(params int[] values)
{
    int total = 0;
    foreach (int value in values)
    {
        total += value;
    }
    return total;
}

Console.WriteLine(SumAll(1, 2, 3, 4));
Console.WriteLine(SumAll());
