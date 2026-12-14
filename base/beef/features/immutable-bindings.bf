using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        let port = 8080;
        let nextPort = port + 1;
        // port = 9090; // compile error: cannot assign to immutable 'let' binding

        Console.WriteLine("{} -> {}", port, nextPort); // 8080 -> 8081
    }
}
