using System;

static (int Last, int Penultimate) LastTwo(int[] values) =>
    (values[^1], values[^2]);

Console.WriteLine(LastTwo([10, 20, 30, 40, 50]));
