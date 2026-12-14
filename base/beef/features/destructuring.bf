using System;

namespace Demo;

enum Point
{
    case Coords(int x, int y);
}

class Program
{
    public static void Main()
    {
        Point point = .Coords(3, 4);
        let pair = ("Ada", 42);

        let (name, score) = pair;
        if (point case .Coords(let x, let y))
        {
            Console.WriteLine("x={} y={} name={} score={}", x, y, name, score);
        }
    }
}
