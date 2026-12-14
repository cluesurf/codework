using System;
using System.Collections.Generic;
using System.Linq;

static int OddSquareSum(IEnumerable<int> items) =>
    items.Where(value => value % 2 != 0)
         .Select(value => value * value)
         .Sum();

Console.WriteLine(OddSquareSum([1, 2, 3, 4, 5]));
