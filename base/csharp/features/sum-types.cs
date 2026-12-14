using System;

static double Area(Shape shape) => shape switch
{
    Shape.Circle(var radius) => Math.PI * radius * radius,
    Shape.Rectangle(var width, var height) => width * height,
    _ => throw new ArgumentOutOfRangeException(nameof(shape)),
};

Console.WriteLine($"{Area(new Shape.Circle(2.0)):F5}");
Console.WriteLine($"{Area(new Shape.Rectangle(3.0, 4.0)):F1}");

abstract record Shape
{
    private Shape() { }
    public sealed record Circle(double Radius) : Shape;
    public sealed record Rectangle(double Width, double Height) : Shape;
}
