using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        let point = (x: 3, y: 4);
        int sum = point.x + point.1;
        Console.WriteLine("x={} y={} sum={}", point.x, point.1, sum); // x=3 y=4 sum=7
    }
}
