using System;

namespace Demo;

class Program
{
    [CLink]
    public static extern int32 abs(int32 value);

    public static void Main()
    {
        Console.WriteLine(abs(-42)); // 42
        Console.WriteLine(abs(17));  // 17
    }
}
