using System;

namespace Demo;

class Program
{
    static int Sum(Span<int> slice)
    {
        int total = 0;
        for (let value in slice)
            total += value;
        return total;
    }

    public static void Main()
    {
        int[5] data = .(10, 20, 30, 40, 50);
        Span<int> full = data;
        Span<int> middle = full.Slice(1, 3);

        bool sameAddr = (&middle[0] == &data[1]);
        Console.WriteLine("sum={} sameAddr={}", Sum(middle), sameAddr); // sum=90 sameAddr=True
    }
}
