using System;

namespace Demo;

class Program
{
    static int SumPositive(Span<int> items)
    {
        int total = 0;
        for (let value in items)
        {
            if (value < 0)
                continue;
            total += value;
        }
        return total;
    }

    public static void Main()
    {
        int[5] items = .(3, -1, 4, -2, 5);
        Console.WriteLine(SumPositive(items)); // 12
    }
}
