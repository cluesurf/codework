using System;

namespace Demo;

class Program
{
    /// <summary>
    /// Doubles the supplied integer value.
    /// </summary>
    /// <param name="n">The integer input to double.</param>
    /// <returns>The value of <paramref name="n"/> multiplied by 2.</returns>
    public static int Double(int n)
    {
        return n * 2;
    }

    public static void Main()
    {
        Console.WriteLine(Double(6)); // 12
    }
}
