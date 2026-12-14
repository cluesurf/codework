using System;

namespace Demo;

class Program
{
    static int ActiveValue()
    {
        /* Outer block comment wrapping an older implementation:
        int legacy = 10;
        /* Inner nested block comment around a disabled branch:
        if (legacy > 0)
            return legacy;
        */
        return 0;
        */
        return 42;
    }

    public static void Main()
    {
        Console.WriteLine(ActiveValue()); // 42
    }
}
