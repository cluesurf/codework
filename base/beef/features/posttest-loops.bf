using System;

namespace Demo;

class Program
{
    static int CountDigits(int n)
    {
        var n;
        int digits = 0;
        do
        {
            digits++;
            n /= 10;
        }
        while (n > 0);
        return digits;
    }

    public static void Main()
    {
        Console.WriteLine(CountDigits(0));    // 1
        Console.WriteLine(CountDigits(4096)); // 4
    }
}
