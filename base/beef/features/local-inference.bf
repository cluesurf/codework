using System;
using System.Collections;

namespace Demo;

class Program
{
    static int Summarize()
    {
        let count = 42;
        let scores = scope List<double>() { 1.5, 2.5 };
        return count + scores.Count;
    }

    public static void Main()
    {
        Console.WriteLine(Summarize()); // 44
    }
}
