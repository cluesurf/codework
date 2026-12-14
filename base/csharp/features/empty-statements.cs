using System;

static int SumNonZero(int[] items)
{
    int total = 0;
    foreach (int item in items)
    {
        if (item == 0)
            ;
        else
            total += item;
    }
    return total;
}

Console.WriteLine(SumNonZero([0, 4, 0, 6]));
Console.WriteLine(SumNonZero([0, 0]));
