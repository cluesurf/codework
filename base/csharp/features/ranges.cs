using System;
using System.Linq;

static int SumEvenRange(int start, int end, int step)
{
    int count = (end - start) / step + 1;
    return Enumerable.Range(0, count)
        .Select(offset => start + offset * step)
        .Sum();
}

Console.WriteLine(SumEvenRange(2, 10, 2));
