using System;

namespace Demo;

class Program
{
    // Computes twice the provided integer input.
    static int DoubleValue(int n)
    {
        return n * 2; // multiply input by 2
    }

    public static void Main()
    {
        Console.WriteLine(DoubleValue(6));  // 12
        Console.WriteLine(DoubleValue(-3)); // -6
    }
}
