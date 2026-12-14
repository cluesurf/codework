using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int32 leftShift = 3 << 2;
        int32 arithRight = -16 >> 2;
        uint32 logicalRight = ((uint32)(-16)) >> 2;

        Console.WriteLine("{} {} {}", leftShift, arithRight, logicalRight); // 12 -4 1073741820
    }
}
