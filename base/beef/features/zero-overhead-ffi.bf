using System;

namespace Demo;

class Program
{
    [CLink]
    public static extern double hypot(double x, double y);

    public static void Main()
    {
        Console.WriteLine(hypot(3.0, 4.0));  // 5
        Console.WriteLine(hypot(5.0, 12.0)); // 13
    }
}
