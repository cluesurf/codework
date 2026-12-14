using System;

namespace Demo;

class Program
{
    static int Sum(Span<int> values)
    {
        int total = 0;
        for (let value in values)
            total += value;
        return total;
    }

    public static void Main()
    {
        int[5] items = .(10, 20, 30, 40, 50);
        Span<int> view = items;
        Span<int> middle = view.Slice(1, 3);
        Console.WriteLine(Sum(middle)); // 90
    }
}
