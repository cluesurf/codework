using System;
using System.Collections.Generic;
using System.Linq;

static IEnumerable<int> Naturals()
{
    for (int value = 1; ; value++)
    {
        yield return value;
    }
}

int[] evens = Naturals()
    .Where(value => value % 2 == 0)
    .Take(4)
    .ToArray();

Console.WriteLine(string.Join(", ", evens));
