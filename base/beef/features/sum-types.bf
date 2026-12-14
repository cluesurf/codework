using System;

namespace Demo;

enum Shape
{
    case Circle(double radius);
    case Rectangle(double width, double height);
}

class Program
{
    static double Area(Shape shape)
    {
        switch (shape)
        {
        case .Circle(let radius):
            return 3.141592653589793 * radius * radius;
        case .Rectangle(let width, let height):
            return width * height;
        }
    }

    public static void Main()
    {
        Console.WriteLine(Area(.Circle(2.0)));         // 12.56637
        Console.WriteLine(Area(.Rectangle(3.0, 4.0))); // 12
    }
}
