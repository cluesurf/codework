using System;

namespace Demo;

class Program
{
    const int MaxRetries = 3;

    static int TotalAttempts(int extra)
    {
        return MaxRetries + extra;
    }

    public static void Main()
    {
        Console.WriteLine(TotalAttempts(2)); // 5
    }
}
