using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int[] values = new int[4](5, 10, 15, 20);

        int sum = 0;
        for (let value in values)
            sum += value;

        delete values;
        values = null;

        Console.WriteLine("sum={} freed={}", sum, values == null); // sum=50 freed=True
    }
}
