using System;

namespace Demo;

class Program
{
    static double CircleArea(double radius)
    {
        return 3.141592653589793 * radius * radius;
    }

    public static void Main()
    {
        double area = CircleArea(2.5);
        double inf = 1.0 / 0.0;
        double nan = 0.0 / 0.0;

        Console.WriteLine(area);          // 19.634954084936208
        Console.WriteLine(inf.IsInfinity); // True
        Console.WriteLine(nan.IsNaN);      // True
    }
}
