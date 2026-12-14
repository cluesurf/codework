using System;

namespace Demo;

class Program
{
    static (int inner, int outer) BlockScopeDemo()
    {
        int total = 10;
        int innerTotal = 0;
        {
            int total = 25;
            innerTotal = total;
        }
        return (innerTotal, total);
    }

    public static void Main()
    {
        let (inner, outer) = BlockScopeDemo();
        Console.WriteLine("({}, {})", inner, outer); // (25, 10)
    }
}
