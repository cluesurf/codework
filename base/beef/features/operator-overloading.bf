using System;

namespace Demo;

struct Vec2
{
    public int x;
    public int y;

    public this(int x, int y)
    {
        this.x = x;
        this.y = y;
    }

    public static Vec2 operator+(Vec2 lhs, Vec2 rhs)
    {
        return Vec2(lhs.x + rhs.x, lhs.y + rhs.y);
    }
}

class Program
{
    public static void Main()
    {
        let sum = Vec2(1, 2) + Vec2(3, 4);
        Console.WriteLine("Vec2({}, {})", sum.x, sum.y); // Vec2(4, 6)
    }
}
