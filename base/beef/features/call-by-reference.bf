using System;

namespace Demo;

class Program
{
    static void SwapValues(ref int left, ref int right)
    {
        let saved = left;
        left = right;
        right = saved;
    }

    public static void Main()
    {
        int alpha = 10;
        int beta = 25;
        SwapValues(ref alpha, ref beta);
        Console.WriteLine("alpha={} beta={}", alpha, beta); // alpha=25 beta=10
    }
}
