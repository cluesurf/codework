using System;

namespace Demo;

class Program
{
    static int ResolveTimeout(int? timeout)
    {
        return timeout ?? 30;
    }

    public static void Main()
    {
        Console.WriteLine(ResolveTimeout(null)); // 30
        Console.WriteLine(ResolveTimeout(0));    // 0
        Console.WriteLine(ResolveTimeout(10));   // 10
    }
}
