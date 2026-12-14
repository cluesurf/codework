using System;
using System.Collections.Generic;
using System.Linq;

static IEnumerable<int> Fibonacci()
{
    int previous = 0;
    int current = 1;
    while (true)
    {
        yield return previous;
        (previous, current) = (current, previous + current);
    }
}

Console.WriteLine(string.Join(", ", Fibonacci().Take(6)));
