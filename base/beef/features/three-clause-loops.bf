using System;

namespace Demo;

class Program
{
    static int SumPowersBelow(int limit)
    {
        int total = 0;
        for (int x = 1; x < limit; x *= 2)
            total += x;
        return total;
    }

    public static void Main()
    {
        Console.WriteLine(SumPowersBelow(100)); // 127
        Console.WriteLine(SumPowersBelow(10));  // 15
    }
}
