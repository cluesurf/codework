using System;

namespace Demo;

abstract class Shape
{
    public abstract double Area();

    public void Summary(String outText)
    {
        outText.AppendF("area={}", Area());
    }
}

class Rectangle : Shape
{
    double mWidth;
    double mHeight;

    public this(double width, double height)
    {
        mWidth = width;
        mHeight = height;
    }

    public override double Area() => mWidth * mHeight;
}

class Program
{
    public static void Main()
    {
        let rect = scope Rectangle(4.0, 5.0);
        let summary = scope String();
        rect.Summary(summary);
        Console.WriteLine(summary); // area=20.0
    }
}
