using System;

namespace Demo;

class Rectangle
{
    public int Width;
    public int Height;
    public int Area;

    public this(int width, int height)
    {
        Runtime.Assert(width > 0 && height > 0, "dimensions must be positive");
        Width = width;
        Height = height;
        Area = width * height;
    }
}

class Program
{
    public static void Main()
    {
        let rect = scope Rectangle(3, 6);
        Console.WriteLine("w={} h={} area={}", rect.Width, rect.Height, rect.Area);
        // let bad = scope Rectangle(-1, 4); // triggers assertion error
    }
}
