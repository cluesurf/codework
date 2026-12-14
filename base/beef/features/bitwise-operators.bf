using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int maskA = 0b1100;
        int maskB = 0b1010;

        int andVal = maskA & maskB;
        int orVal = maskA | maskB;
        int xorVal = maskA ^ maskB;
        int notVal = (~maskA) & 0b1111;

        Console.WriteLine("{} {} {} {}", andVal, orVal, xorVal, notVal); // 8 14 6 3
    }
}
