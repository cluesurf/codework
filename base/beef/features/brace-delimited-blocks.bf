using System;

namespace Demo;

class Program
{
    static int Clamp(int value, int low, int high)
    {
        if (value < low)
        {
            return low;
        }
        else if (value > high)
        {
            return high;
        }
        else
        {
            return value;
        }
    }

    public static void Main()
    {
        Console.WriteLine(Clamp(15, 0, 10)); // 10
        Console.WriteLine(Clamp(-3, 0, 10)); // 0
        Console.WriteLine(Clamp(7, 0, 10));  // 7
    }
}
