using System;

Vec2 sum = new Vec2(1, 2) + new Vec2(3, 4);
Console.WriteLine(sum);

readonly record struct Vec2(int X, int Y)
{
    public static Vec2 operator +(Vec2 left, Vec2 right) =>
        new(left.X + right.X, left.Y + right.Y);
}
