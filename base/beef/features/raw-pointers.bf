using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int count = 10;
        int* ptr = &count;
        *ptr = 25;

        Console.WriteLine(count); // 25
    }
}
