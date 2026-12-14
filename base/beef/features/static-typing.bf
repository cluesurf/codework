using System;

namespace Demo;

class Program
{
    static int LineTotal(int unitPrice, int quantity)
    {
        return unitPrice * quantity;
    }

    public static void Main()
    {
        int total = LineTotal(15, 3);
        Console.WriteLine(total); // 45
    }
}
