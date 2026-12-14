using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int million = 1'000'000;
        int mask = 0b1111'0000;
        bool equal = million == 1000000;

        Console.WriteLine("{} {} {}", million, mask, equal); // 1000000 240 True
    }
}
