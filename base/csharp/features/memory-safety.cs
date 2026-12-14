using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;

static int SumSlice(ReadOnlySpan<int> slice)
{
    int total = 0;
    foreach (int value in slice) total += value;
    return total;
}

var values = new List<int> { 2, 4, 6 };
int total = SumSlice(CollectionsMarshal.AsSpan(values));
values.Add(8);
Console.WriteLine($"sum={total}, len={values.Count}");
