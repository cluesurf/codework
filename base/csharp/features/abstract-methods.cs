using System;

Shape rect = new Rectangle(4.0, 5.0);
Console.WriteLine(rect.Summary());

abstract class Shape
{
    public abstract double Area();
    public string Summary() => $"area={Area():F1}";
}

sealed class Rectangle(double width, double height) : Shape
{
    public override double Area() => width * height;
}
