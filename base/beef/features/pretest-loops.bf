using System;

namespace Demo;

class Program
{
    static int Halvings(int n)
    {
        var n;
        int steps = 0;
        while (n > 1)
        {
            n /= 2;
            steps++;
        }
        return steps;
    }

    public static void Main()
    {
        Console.WriteLine(Halvings(16)); // 4
        Console.WriteLine(Halvings(1));  // 0
    }
}
