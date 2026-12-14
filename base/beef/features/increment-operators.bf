using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int counter = 5;
        int before = counter++;
        int after = ++counter;

        Console.WriteLine("before={} after={} counter={}", before, after, counter); // 5 7 7
    }
}
