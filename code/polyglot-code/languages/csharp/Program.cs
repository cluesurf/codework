using System;
using System.Collections.Generic;

class Program
{
    static long Fact(int n) => n <= 1 ? 1 : n * Fact(n - 1);

    static void Main()
    {
        Console.WriteLine("Hello, World! - Rayyan Anwar");
        var list = new List<long>();
        long a = 0, b = 1;
        for (int i = 0; i < 10; i++) { list.Add(a); (a, b) = (b, a + b); }
        Console.WriteLine("Fibonacci(10): " + string.Join(" ", list));
        Console.WriteLine("Factorial(5): " + Fact(5));
    }
}
