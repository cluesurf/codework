using System;

namespace Demo;

class Program
{
    static int sBaseOffset = 10;

    static int AddBase(int x)
    {
        return x + sBaseOffset;
    }

    static int CallWithLocalShadow()
    {
        int sBaseOffset = 100;
        let result = AddBase(5);
        Console.WriteLine("addBase={} callerLocal={}", result, sBaseOffset);
        return result;
    }

    public static void Main()
    {
        Console.WriteLine(CallWithLocalShadow()); // 15
    }
}
