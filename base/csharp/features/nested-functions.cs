using System;

static double Hypotenuse(double width, double height)
{
    static double Square(double value) => value * value;
    return Math.Sqrt(Square(width) + Square(height));
}

Console.WriteLine(Hypotenuse(3.0, 4.0));
Console.WriteLine(Hypotenuse(5.0, 12.0));
