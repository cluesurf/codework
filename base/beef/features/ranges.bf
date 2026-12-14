using System;

namespace Demo;

class Program
{
    static int SumEvenRange(int start, int stop, int step)
    {
        int total = 0;
        for (let value in start...stop)
        {
            if ((value - start) % step == 0)
                total += value;
        }
        return total;
    }

    public static void Main()
    {
        Console.WriteLine(SumEvenRange(2, 10, 2)); // 30
    }
}
