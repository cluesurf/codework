using System;
using System.Collections;

namespace Demo;

class Program
{
    public static void Main()
    {
        let numbers = scope List<int>() { 1, 2, 3 };
        let doubled = scope List<int>();
        for (let value in numbers)
            doubled.Add(value * 2);

        var sum = 0;
        for (let value in doubled)
            sum += value;

        Console.WriteLine(sum); // 12
    }
}
