using System;

namespace Demo;

class Program
{
    static int SumAll(params Span<int> values)
    {
        int total = 0;
        for (let value in values)
            total += value;
        return total;
    }

    public static void Main()
    {
        Console.WriteLine(SumAll(1, 2, 3, 4)); // 10
        Console.WriteLine(SumAll());           // 0
    }
}
