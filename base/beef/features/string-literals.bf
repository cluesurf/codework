using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        StringView greeting = "Hello, \"world\"\n";
        Console.Write(greeting);
        Console.WriteLine(greeting.Length); // 15
    }
}
