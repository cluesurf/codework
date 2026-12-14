using System;

static double Area(Shape shape) => shape switch
{
    Circle(var radius) => Math.PI * radius * radius,
    Rectangle(var width, var height) => width * height,
    _ => throw new ArgumentOutOfRangeException(nameof(shape)),
};

Console.WriteLine(Area(new Rectangle(3, 4)));
Console.WriteLine($"{Area(new Circle(2)):F3}");

abstract record Shape;
sealed record Circle(double Radius) : Shape;
sealed record Rectangle(double Width, double Height) : Shape;
