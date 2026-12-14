using System;

static int SumPositive(int[] items)
{
    int total = 0;
    foreach (int item in items)
    {
        if (item < 0)
        {
            continue;
        }
        total += item;
    }
    return total;
}

Console.WriteLine(SumPositive([3, -1, 4, -2, 5]));
Console.WriteLine(SumPositive([-5, -1]));
