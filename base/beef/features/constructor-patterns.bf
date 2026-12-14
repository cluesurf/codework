using System;

namespace Demo;

enum Shape
{
    case Circle(double r);
    case Rect(double w, double h);
}

class Program
{
    static double Area(Shape shape)
    {
        switch (shape)
        {
        case .Circle(let r):
            return 3.141592653589793 * r * r;
        case .Rect(let w, let h):
            return w * h;
        }
    }

    public static void Main()
    {
        Console.WriteLine(Area(.Rect(3.0, 4.0))); // 12
        Console.WriteLine(Area(.Circle(2.0)));    // 12.56637
    }
}
