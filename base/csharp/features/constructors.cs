using System;

var rectangle = new Rectangle(3, 6);
Console.WriteLine($"width={rectangle.Width}, height={rectangle.Height}, area={rectangle.Area}");

try { _ = new Rectangle(-1, 4); }
catch (ArgumentOutOfRangeException error) { Console.WriteLine(error.ParamName); }

sealed class Rectangle
{
    public int Width { get; }
    public int Height { get; }
    public int Area { get; }

    public Rectangle(int width, int height)
    {
        if (width <= 0) throw new ArgumentOutOfRangeException(nameof(width));
        if (height <= 0) throw new ArgumentOutOfRangeException(nameof(height));
        Width = width;
        Height = height;
        Area = width * height;
    }
}
