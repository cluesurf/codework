using System;

namespace Demo;

typealias Point2D = (double, double);

class Program
{
    static double Manhattan(Point2D p)
    {
        return Math.Abs(p.0) + Math.Abs(p.1);
    }

    public static void Main()
    {
        Console.WriteLine(Manhattan((3.0, 4.0))); // 7
    }
}
