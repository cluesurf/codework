using System;

namespace Demo;

class Program
{
    static int PositiveRatio(int numerator, int denominator)
    {
        Runtime.Assert(denominator > 0, "denominator must be positive");
        return numerator / denominator;
    }

    public static void Main()
    {
        Console.WriteLine(PositiveRatio(10, 2)); // 5
        // PositiveRatio(10, 0); // triggers runtime assertion failure
    }
}
