using System;

namespace Demo;

enum TrafficLight
{
    Red,
    Yellow,
    Green
}

class Program
{
    static TrafficLight NextLight(TrafficLight light)
    {
        switch (light)
        {
        case .Red:    return .Green;
        case .Green:  return .Yellow;
        case .Yellow: return .Red;
        }
    }

    public static void Main()
    {
        Console.WriteLine(NextLight(.Red));    // Green
        Console.WriteLine(NextLight(.Green));  // Yellow
        Console.WriteLine(NextLight(.Yellow)); // Red
    }
}
