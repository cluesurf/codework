using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        let bin = 0b101010;
        let oct = 0o52;
        let hex = 0x2A;

        bool allEqual = (bin == 42) && (oct == 42) && (hex == 42);
        Console.WriteLine("{} {} {} {}", bin, oct, hex, allEqual);
    }
}
